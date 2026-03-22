#!/bin/bash
# ═══════════════════════════════════════════════════════════
# XYZ University — Guia de Comandos Kubernetes
# Entregas 3 e 4 — Optativa I (IFGoiano 2026)
# ═══════════════════════════════════════════════════════════

# ──────────────────────────────────────────────────────────
# PRÉ-REQUISITO: publicar a imagem no Docker Hub
# ──────────────────────────────────────────────────────────

# 1. Fazer login no Docker Hub
docker login

# 2. Build da imagem (dentro da pasta student-app/)
docker build -t seuusuario/student-app:1.0 .

# 3. Enviar para o Docker Hub
docker push seuusuario/student-app:1.0

# 4. Atualizar o arquivo 06-app-deployment.yaml:
#    Trocar "seuusuario/student-app:1.0" pelo seu usuário real


# ──────────────────────────────────────────────────────────
# OPÇÃO A — Minikube (ambiente local)
# ──────────────────────────────────────────────────────────

# Instalar e iniciar o Minikube
minikube start --cpus=2 --memory=4096

# Instalar o Metrics Server (necessário para o HPA)
minikube addons enable metrics-server

# Habilitar o tunnel para LoadBalancer funcionar localmente
minikube tunnel   # deixe rodando em outro terminal


# ──────────────────────────────────────────────────────────
# OPÇÃO B — Amazon EKS (produção na AWS)
# ──────────────────────────────────────────────────────────

# Criar cluster EKS
eksctl create cluster \
  --name xyz-university \
  --region us-east-1 \
  --nodegroup-name workers \
  --node-type t3.medium \
  --nodes 2 \
  --nodes-min 1 \
  --nodes-max 5

# Instalar Metrics Server no EKS
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml

# Configurar kubectl para o cluster EKS
aws eks update-kubeconfig --region us-east-1 --name xyz-university


# ──────────────────────────────────────────────────────────
# ENTREGA 3 — Aplicar todos os manifests Kubernetes
# ──────────────────────────────────────────────────────────

# Aplicar em ordem (os números no nome garantem a sequência)
kubectl apply -f k8s/

# Ou aplicar arquivo por arquivo:
kubectl apply -f k8s/00-namespace.yaml
kubectl apply -f k8s/01-secret.yaml
kubectl apply -f k8s/02-configmap.yaml
kubectl apply -f k8s/03-pvc.yaml
kubectl apply -f k8s/04-postgres-deployment.yaml
kubectl apply -f k8s/05-postgres-service.yaml
kubectl apply -f k8s/06-app-deployment.yaml
kubectl apply -f k8s/07-app-service.yaml

# Verificar se tudo subiu corretamente
kubectl get all -n student-app

# Acompanhar os Pods iniciando (aguarde STATUS = Running)
kubectl get pods -n student-app --watch

# Ver IP externo do LoadBalancer (pode demorar 1-2 min na AWS)
kubectl get service student-app-service -n student-app


# ──────────────────────────────────────────────────────────
# ENTREGA 4 — Elasticidade com HPA
# ──────────────────────────────────────────────────────────

# Aplicar o HPA
kubectl apply -f k8s/08-hpa.yaml

# Ver status do HPA (TARGETS mostra CPU atual vs limite)
kubectl get hpa -n student-app

# Monitorar em tempo real o escalonamento
kubectl get hpa student-app-hpa -n student-app --watch


# ──────────────────────────────────────────────────────────
# TESTE DE CARGA — simular pico de admissões
# ──────────────────────────────────────────────────────────

# Instalar ferramenta de teste de carga (hey)
# macOS:   brew install hey
# Linux:   go install github.com/rakyll/hey@latest

# Obter o IP externo do serviço
EXTERNAL_IP=$(kubectl get svc student-app-service -n student-app \
  -o jsonpath='{.status.loadBalancer.ingress[0].ip}')

echo "Aplicação disponível em: http://$EXTERNAL_IP"

# Gerar carga: 200 requisições simultâneas por 60 segundos
hey -z 60s -c 200 http://$EXTERNAL_IP/students

# Em outro terminal, observar o HPA escalando os Pods:
kubectl get hpa -n student-app --watch
# Verá: REPLICAS aumentando de 3 para até 10 conforme a carga

# Ver os novos Pods sendo criados:
kubectl get pods -n student-app --watch


# ──────────────────────────────────────────────────────────
# COMANDOS ÚTEIS DE DEBUG
# ──────────────────────────────────────────────────────────

# Logs da aplicação
kubectl logs -f deployment/student-app -n student-app

# Logs do banco
kubectl logs -f deployment/postgres -n student-app

# Descrever um Pod com problemas
kubectl describe pod <nome-do-pod> -n student-app

# Entrar dentro de um Pod
kubectl exec -it deployment/student-app -n student-app -- sh

# Ver uso de CPU/memória dos Pods
kubectl top pods -n student-app


# ──────────────────────────────────────────────────────────
# LIMPEZA — remover tudo do cluster
# ──────────────────────────────────────────────────────────

kubectl delete namespace student-app

# Derrubar o cluster Minikube (local)
minikube stop

# Deletar o cluster EKS (evita cobranças na AWS)
eksctl delete cluster --name xyz-university --region us-east-1
