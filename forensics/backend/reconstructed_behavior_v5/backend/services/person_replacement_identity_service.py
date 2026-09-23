"""Forensic V5 reconstruction of person_replacement_identity_service.

High-confidence: vector normalization/similarity helpers, input/output schema, defaults.
Medium-confidence: exact greedy matching/cluster merge order and confidence formula.
This is NOT byte-for-byte original source and is not wired into the runtime.
"""
from __future__ import annotations
from collections import defaultdict
import math
import numpy as np

DEFAULTS = {
    "auto_threshold": 0.78,
    "review_threshold": 0.68,
    "ambiguity_margin": 0.06,
    "max_shot_gap": 2,
}


def _clamp(value, minimum, maximum):
    return max(minimum, min(maximum, value))


def _unit_vector(value):
    vector = np.asarray(value, dtype=np.float32).reshape(-1)
    norm = float(np.linalg.norm(vector))
    if vector.size <= 0 or not math.isfinite(norm) or norm <= 1e-8:
        raise ValueError("人物特征向量无效")
    return vector / norm


def _similarity(left, right):
    return _clamp(float(np.dot(_unit_vector(left), _unit_vector(right))), 0.0, 1.0)


def _centroid(samples):
    if not samples:
        raise ValueError("人物特征向量无效")
    return _unit_vector(np.mean([sample["embedding"] for sample in samples], axis=0))


def _sample_sort_key(sample):
    return (
        int(sample.get("sourceOrder", 0)),
        int(sample.get("shotIndex", 0)),
        float(sample.get("shotTimeSec", 0.0)),
        int(sample.get("personIndex", 0)),
    )


def _normalise_samples(samples):
    normalised = []
    embedding_size = None
    for position, raw in enumerate(samples or []):
        if not isinstance(raw, dict):
            continue
        shot_id = str(raw.get("shotId") or "").strip()
        person_id = str(raw.get("personId") or "").strip()
        if not shot_id or not person_id:
            continue
        embedding = _unit_vector(raw.get("embedding"))
        if embedding_size is None:
            embedding_size = int(embedding.size)
        elif int(embedding.size) != embedding_size:
            raise ValueError("人物特征向量维度不一致")
        normalised.append({
            **raw,
            "shotId": shot_id,
            "personId": person_id,
            "sourceId": str(raw.get("sourceId") or ""),
            "sourceOrder": int(raw.get("sourceOrder") or 0),
            "shotIndex": int(raw.get("shotIndex") or 0),
            "shotTimeSec": float(raw.get("shotTimeSec") or 0.0),
            "personIndex": int(raw.get("personIndex") or position),
            "detectionConfidence": _clamp(float(raw.get("detectionConfidence") or 0.0), 0.0, 1.0),
            "cropQuality": _clamp(float(raw.get("cropQuality") or 0.0), 0.0, 1.0),
            "embedding": embedding,
        })
    return sorted(normalised, key=_sample_sort_key)


def _append_to_tracklet(tracklet, sample, weak_link=False):
    if tracklet.get("samples"):
        similarity = _similarity(tracklet["centroid"], sample["embedding"])
        tracklet.setdefault("linkSimilarities", []).append(similarity)
    tracklet.setdefault("samples", []).append(sample)
    tracklet.setdefault("shotKeys", set()).add((sample.get("sourceId"), sample.get("shotIndex")))
    tracklet["centroid"] = _centroid(tracklet["samples"])
    tracklet["lastShotIndex"] = int(sample.get("shotIndex") or 0)
    tracklet["weakLink"] = bool(tracklet.get("weakLink") or weak_link)
    return tracklet


def _build_tracklets(samples, auto_threshold, review_threshold, max_shot_gap):
    """Medium-confidence greedy temporal association reconstructed from names/constants."""
    by_source = defaultdict(list)
    for sample in samples:
        by_source[sample.get("sourceId")].append(sample)

    tracklets = []
    for _, source_samples in sorted(by_source.items(), key=lambda item: str(item[0])):
        by_shot = defaultdict(list)
        for sample in source_samples:
            by_shot[int(sample.get("shotIndex") or 0)].append(sample)
        active = []
        for shot_index, detections in sorted(by_shot.items()):
            active = [t for t in active if shot_index - int(t.get("lastShotIndex", shot_index)) <= max_shot_gap]
            unmatched_tracklets = set(range(len(active)))
            unmatched_detections = set(range(len(detections)))
            candidates = []
            for tracklet_index in unmatched_tracklets:
                for detection_index in unmatched_detections:
                    similarity = _similarity(active[tracklet_index]["centroid"], detections[detection_index]["embedding"])
                    if similarity >= review_threshold:
                        candidates.append((similarity, tracklet_index, detection_index))
            for similarity, tracklet_index, detection_index in sorted(candidates, reverse=True):
                if tracklet_index not in unmatched_tracklets or detection_index not in unmatched_detections:
                    continue
                _append_to_tracklet(active[tracklet_index], detections[detection_index], weak_link=similarity < auto_threshold)
                unmatched_tracklets.remove(tracklet_index)
                unmatched_detections.remove(detection_index)
            for detection_index in sorted(unmatched_detections):
                sample = detections[detection_index]
                tracklet = {"samples": [], "shotKeys": set(), "linkSimilarities": [], "weakLink": False}
                _append_to_tracklet(tracklet, sample, weak_link=False)
                tracklets.append(tracklet)
                active.append(tracklet)
    return tracklets


class _DisjointSet:
    def __init__(self, size):
        self.parent = list(range(size))

    def find(self, index):
        while self.parent[index] != index:
            self.parent[index] = self.parent[self.parent[index]]
            index = self.parent[index]
        return index

    def union(self, left, right):
        left_root, right_root = self.find(left), self.find(right)
        if left_root == right_root:
            return left_root
        keep, merge = (left_root, right_root) if left_root < right_root else (right_root, left_root)
        self.parent[merge] = keep
        return keep


def _cluster_tracklets(tracklets, auto_threshold=0.78, review_threshold=0.68):
    """Medium-confidence cluster reconstruction using native variable names and thresholds."""
    if not tracklets:
        return []
    disjoint = _DisjointSet(len(tracklets))
    candidates = []
    for left in range(len(tracklets)):
        for right in range(left + 1, len(tracklets)):
            if set(tracklets[left].get("shotKeys", ())) & set(tracklets[right].get("shotKeys", ())):
                continue
            similarity = _similarity(tracklets[left]["centroid"], tracklets[right]["centroid"])
            if similarity >= review_threshold:
                candidates.append((similarity, left, right))
    for similarity, left, right in sorted(candidates, reverse=True):
        left_root, right_root = disjoint.find(left), disjoint.find(right)
        if left_root == right_root:
            continue
        # Native metadata includes combined centroid and minimum_tracklet_similarity checks.
        members = [i for i in range(len(tracklets)) if disjoint.find(i) in (left_root, right_root)]
        combined_samples = [s for i in members for s in tracklets[i]["samples"]]
        combined_centroid = _centroid(combined_samples)
        minimum_tracklet_similarity = min(_similarity(combined_centroid, tracklets[i]["centroid"]) for i in members)
        if minimum_tracklet_similarity >= review_threshold:
            root = disjoint.union(left_root, right_root)
            if similarity < auto_threshold:
                tracklets[root]["weakLink"] = True
    groups = defaultdict(list)
    for index in range(len(tracklets)):
        groups[disjoint.find(index)].append(index)
    clusters = []
    for tracklet_indices in groups.values():
        cluster_samples = [s for i in tracklet_indices for s in tracklets[i]["samples"]]
        clusters.append({
            "trackletIndices": tracklet_indices,
            "samples": cluster_samples,
            "centroid": _centroid(cluster_samples),
            "weakLink": any(tracklets[i].get("weakLink") for i in tracklet_indices),
        })
    return clusters


def associate_person_embeddings(samples, auto_threshold=0.78, review_threshold=0.68, ambiguity_margin=0.06, max_shot_gap=2):
    """Behavior-oriented reconstruction of the public identity association function.

    Output field names/defaults are high-confidence. Confidence scoring internals are approximate.
    Embeddings are intentionally not returned, matching the native module description.
    """
    auto_threshold = _clamp(float(auto_threshold), 0.5, 0.99)
    review_threshold = _clamp(float(review_threshold), 0.4, auto_threshold - 0.01)
    ambiguity_margin = _clamp(float(ambiguity_margin), 0.01, 0.25)
    max_shot_gap = max(0, min(8, int(max_shot_gap)))

    normalised = _normalise_samples(samples)
    tracklets = _build_tracklets(normalised, auto_threshold, review_threshold, max_shot_gap)
    clusters = _cluster_tracklets(tracklets, auto_threshold, review_threshold)

    clusters.sort(key=lambda cluster: _sample_sort_key(min(cluster["samples"], key=_sample_sort_key)))
    identity_ids = [f"source-character-{index + 1}" for index in range(len(clusters))]
    identities = []
    assignments = []

    for index, cluster in enumerate(clusters):
        identity_id = identity_ids[index]
        centroid = cluster["centroid"]
        member_similarities = [_similarity(sample["embedding"], centroid) for sample in cluster["samples"]]
        cohesion = min(member_similarities) if member_similarities else 0.0
        external_scores = []
        for other_index, other in enumerate(clusters):
            if other_index != index:
                external_scores.append((_similarity(centroid, other["centroid"]), identity_ids[other_index]))
        external_scores.sort(reverse=True)
        nearest_external = external_scores[0] if external_scores else (0.0, "")
        ambiguous_identity_ids = [identity for score, identity in external_scores if score >= max(review_threshold, nearest_external[0] - ambiguity_margin)]

        minimum_quality = min((min(float(s.get("detectionConfidence", 0.0)), float(s.get("cropQuality", 0.0)) or 1.0) for s in cluster["samples"]), default=0.0)
        # Native constants contain 0.55/0.20/0.35 and a 2.0 margin scale; this is the most conservative evidence-fit formula.
        cohesion_score = _clamp((cohesion - review_threshold) / max(1e-6, auto_threshold - review_threshold), 0.0, 1.0)
        margin_score = _clamp((cohesion - nearest_external[0]) / max(1e-6, ambiguity_margin * 2.0), 0.0, 1.0)
        quality = _clamp(minimum_quality, 0.0, 1.0)
        confidence = _clamp(0.55 * cohesion_score + 0.20 * margin_score + 0.35 * quality, 0.0, 1.0)
        review_required = bool(cluster.get("weakLink") or cohesion < auto_threshold or ambiguous_identity_ids)
        first_sample = min(cluster["samples"], key=_sample_sort_key)
        identities.append({
            "id": identity_id,
            "name": f"原人物{index + 1}",
            "label": f"原人物{index + 1}",
            "confidence": confidence,
            "reviewRequired": review_required,
            "memberCount": len(cluster["samples"]),
            "trackletCount": len(cluster["trackletIndices"]),
            "exemplarShotId": first_sample["shotId"],
            "exemplarPersonId": first_sample["personId"],
            "ambiguousIdentityIds": ambiguous_identity_ids,
        })
        for sample in cluster["samples"]:
            similarity = _similarity(sample["embedding"], centroid)
            assignments.append({
                "shotId": sample["shotId"],
                "personId": sample["personId"],
                "sourceCharacterId": identity_id,
                "identityId": identity_id,
                "label": f"原人物{index + 1}",
                "identityConfidence": confidence,
                "matchSimilarity": similarity,
                "reviewRequired": review_required or similarity < auto_threshold,
                "ambiguousIdentityIds": ambiguous_identity_ids,
            })

    return {
        "identities": identities,
        "assignments": assignments,
        "stats": {
            "sampleCount": len(normalised),
            "trackletCount": len(tracklets),
            "identityCount": len(identities),
            "reviewCount": sum(1 for item in identities if item["reviewRequired"]),
        },
    }
