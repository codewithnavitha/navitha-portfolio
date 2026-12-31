
# Day 1 – Docker and Kubernetes Deployment

## Project
Deployed my personal portfolio using Docker and Kubernetes (k3s) on AWS EC2.

## Architecture
- AWS EC2 – Ubuntu 24.04
- Docker – Container image build
- k3s – Kubernetes cluster
- Nginx – Web server
- NodePort – External access on port 30080

## Deployment
1. Built Docker image from docker/Dockerfile.
2. Built Docker image: navitha-portfolio:v1
3. Imported image into k3s containerd.
4. Created Kubernetes Deployment.
5. Created NodePort Service.
6. Verified website using HTTP 200 OK.

## Troubleshooting 1: ImagePullBackOff

### Problem
Used an invalid image tag:
nginx:invalid-version-999

### Diagnosis
- kubectl describe pod
- kubectl get events

### Root cause
The requested image tag did not exist in Docker Hub.

### Fix
Changed image to nginx:alpine, deleted and recreated the test pod.

### Prevention
- Verify image names and tags.
- Use valid image versions.
- Check registry authentication and connectivity.

## Troubleshooting 2: OOMKilled

### Problem
A Python container attempted to allocate 100 MiB with a 32 MiB memory limit.

### Diagnosis
- kubectl describe pod
- kubectl logs

### Evidence
- Reason: OOMKilled
- Exit code: 137
- Memory limit: 32Mi

### Fix
Increased the test container memory limit to 160Mi.

### Prevention
- Set appropriate memory requests and limits.
- Monitor container memory usage.
- Investigate memory leaks.

## Health Probes

Added HTTP readiness and liveness probes to the portfolio Deployment.

- Readiness: checks whether the application can receive traffic.
- Liveness: checks whether the application should be restarted.

## Kubernetes Diagnostic Commands

| Command | Purpose |
|---|---|
| kubectl get pods | Check pod status |
| kubectl describe pod | Inspect configuration, conditions and events |
| kubectl logs | Read container output |
| kubectl get events | Identify cluster-level events |
| kubectl rollout status | Verify Deployment rollout |

## Cleanup
- Deleted troubleshooting pods.
- Stopped the AWS EC2 instance after completing the lab.


## Screenshots

### Site HTTP 200 + ImagePull error

![Site HTTP 200 + ImagePull error](screenshots/day-01/01-site-http-200-and-imagepull-error.png)

### ImagePullBackOff fixed

![ImagePullBackOff fixed](screenshots/day-01/02-imagepullbackoff-fixed.png)

### OOMKilled exit 137

![OOMKilled exit 137](screenshots/day-01/03-oomkilled-exit-137.png)

### ImagePullBackOff describe/events

![ImagePullBackOff describe/events](screenshots/day-01/04-imagepullbackoff-describe-events.png)

### Readiness and liveness probes

![Readiness and liveness probes](screenshots/day-01/05-readiness-liveness-probes.png)
