# Install AWS Load Balancer Controller with Helm
Ref: https://docs.aws.amazon.com/eks/latest/userguide/lbc-helm.html

```bash
aws sts get-caller-identity --query Account --output text -- get accoubt

eksctl create iamserviceaccount \
    --cluster=demo-eks-cluster \
    --namespace=kube-system \
    --name=aws-load-balancer-controller \
    --attach-policy-arn=arn:aws:iam::851725172472:policy/AWSLoadBalancerControllerIAMPolicy \
    --override-existing-serviceaccounts \
    --region us-east-1 \
    --approve
    
helm repo add eks https://aws.github.io/eks-charts


helm install aws-load-balancer-controller eks/aws-load-balancer-controller \
  -n kube-system \
  --set clusterName=my-cluster \
  --set serviceAccount.create=false \
  --set serviceAccount.name=aws-load-balancer-controller \
  --set region=us-east-1 \
  --set vpcId=vpc-057547f77a03ecdb1 \
  --version 1.13.0
  
aws eks list-clusters --region us-east-1
aws eks update-kubeconfig --name demo-eks-cluster --region us-east-1


eksctl create iamserviceaccount \
  --cluster=demo-eks-cluster \
  --namespace=kube-system \
  --name=aws-load-balancer-controller \
  --attach-policy-arn=arn:aws:iam::851725172472:policy/AWSLoadBalancerControllerIAMPolicy \
  --override-existing-serviceaccounts \
  --region us-east-1 \
  --approve

