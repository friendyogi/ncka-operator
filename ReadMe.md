# ⚙️ Custom Kubernetes Operator (CronJob-based)

This project demonstrates a lightweight, CronJob-triggered Kubernetes operator. The operator is packaged into a Docker image and run periodically to apply logic defined in code, typically using `kubectl` or scripting.

---

## 📁 Project Structure

| File                      | Description                                                      |
|---------------------------|------------------------------------------------------------------|
| `Dockerfile`              | Builds the operator container (e.g., Python, Bash-based logic)   |
| `operator-cronjob.yaml`   | Kubernetes CronJob to run the operator on a schedule             |
| `operator-prerequisites.yaml` | RBAC, ServiceAccount, and other setup required for the operator |

---

## 🚀 Getting Started

### 1. Build and Push Docker Image

```bash
# Set variables
ECR_URI=<your-aws-account>.dkr.ecr.<region>.amazonaws.com/demo-operator

# Build and push
docker build -t demo-operator:latest .
docker tag demo-operator:latest $ECR_URI:latest
docker push $ECR_URI:latest
```

# 2. Deploy to Kubernetes
```
# Apply prerequisites: RBAC, ServiceAccount, etc.
kubectl apply -f operator-prerequisites.yaml

# Apply the CronJob
kubectl apply -f operator-cronjob.yaml
```

# 3. View CronJob Status
```
kubectl get cronjob -n <your-namespace>
kubectl get jobs -n <your-namespace>
kubectl logs job/<job-name> -n <your-namespace>
```

# 🔁 Making Changes
* Modify the operator logic (usually in the image built via Dockerfile)
* Rebuild and push the image
* Update the image tag in operator-cronjob.yaml
* Reapply the manifest:
```
kubectl apply -f operator-cronjob.yaml
```

# 🧹 Cleanup
```
kubectl delete -f operator-cronjob.yaml
kubectl delete -f operator-prerequisites.yaml
```

# 📜 License

MIT License – use freely, modify responsibly.

# 🙋 Author

Yogesh Vaishnav
GitOps, EKS, and Kubernetes enthusiast.
