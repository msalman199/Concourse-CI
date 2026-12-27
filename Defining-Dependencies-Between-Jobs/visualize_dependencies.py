#!/usr/bin/env python3
"""Pipeline dependency visualizer for a GitLab CI YAML file."""

import sys
import yaml

def parse_gitlab_ci(filename):
    with open(filename, 'r') as f:
        config = yaml.safe_load(f)

    stages = config.get('stages', [])
    jobs = {}
    for key, value in config.items():
        if isinstance(value, dict) and 'script' in value:
            jobs[key] = {
                'stage': value.get('stage', 'unknown'),
                'needs': value.get('needs', [])
            }
    return jobs, stages

def check_cycles(jobs):
    visiting = set()
    visited = set()

    def visit(node, path):
        if node in visited:
            return None
        if node in visiting:
            return path + [node]
        visiting.add(node)
        for dep in jobs.get(node, {}).get('needs', []):
            cycle = visit(dep, path + [node])
            if cycle:
                return cycle
        visiting.discard(node)
        visited.add(node)
        return None

    for job in jobs:
        cycle = visit(job, [])
        if cycle:
            return cycle
    return None

def visualize(jobs, stages):
    print("=" * 60)
    print("PIPELINE DEPENDENCY VISUALIZATION")
    print("=" * 60)

    stage_jobs = {}
    for job_name, info in jobs.items():
        stage_jobs.setdefault(info['stage'], []).append(job_name)

    for stage in stages:
        if stage in stage_jobs:
            print(f"\nSTAGE: {stage.upper()}")
            print("-" * 40)
            for job in stage_jobs[stage]:
                needs = jobs[job]['needs']
                dep_text = ', '.join(needs) if needs else 'none'
                print(f"  {job}  (depends on: {dep_text})")

    print("\nDEPENDENCY EDGES:")
    print("-" * 40)
    for job_name, info in jobs.items():
        if info['needs']:
            for dep in info['needs']:
                print(f"{dep} --> {job_name}")
        else:
            print(f"[START] --> {job_name}")

if __name__ == "__main__":
    filename = sys.argv[1] if len(sys.argv) > 1 else ".gitlab-ci.yml"
    jobs, stages = parse_gitlab_ci(filename)

    cycle = check_cycles(jobs)
    if cycle:
        print(f"ERROR: circular dependency detected: {' -> '.join(cycle)}")
        sys.exit(1)

    visualize(jobs, stages)
    print("\nNo circular dependencies detected.")
