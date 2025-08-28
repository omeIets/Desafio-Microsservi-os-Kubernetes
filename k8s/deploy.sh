#!/bin/bash

# Script para fazer o deploy completo da aplicação no Kubernetes

echo "Iniciando deploy no Kubernetes..."

# Criar namespace
echo "Criando namespace..."
kubectl apply -f namespace.yaml

# Aguardar um momento
sleep 2

# Deploy dos Secrets e ConfigMaps
echo "Aplicando Secrets..."
kubectl apply -f mysql-secret.yaml

echo "Aplicando ConfigMaps..."
kubectl apply -f nginx-configmap.yaml
kubectl apply -f mysql-initdb-configmap.yaml

# Deploy do MySQL
echo "Fazendo deploy do MySQL..."
kubectl apply -f mysql-persistent-volume.yaml
kubectl apply -f mysql.yaml

# Aguardar MySQL ficar pronto
echo "guardando MySQL ficar pronto..."
kubectl wait --for=condition=ready pod -l app=mysql -n app-namespace-aluno --timeout=300s

# Deploy dos recursos do MySQL
echo "Aplicando persistencia, secret e config do MySQL..."
kubectl apply -f mysql-persistent-volume.yaml
kubectl apply -f mysql-secret.yaml
kubectl apply -f mysql-initdb-configmap.yaml
kubectl apply -f mysql.yaml
sleep 15
echo "Aguardando pod do MySQL ficar pronto..."
kubectl wait --for=condition=ready pod -l app=mysql -n app-namespace --timeout=300s
echo "✅ MySQL está pronto!"

# Deploy das aplicações backend
echo "Fazendo deploy das aplicações backend..."
kubectl apply -f boletim-deployment.yaml
kubectl apply -f diario-deployment.yaml
kubectl apply -f documentos.yaml
kubectl apply -f horario.yaml

# Aguardar os pods ficarem prontos
echo "Aguardando pods das aplicações ficarem prontos..."
kubectl wait --for=condition=ready pod -l app=boletim -n app-namespace-aluno --timeout=300s
kubectl wait --for=condition=ready pod -l app=diario -n app-namespace-aluno --timeout=300s
kubectl wait --for=condition=ready pod -l app=documentos -n app-namespace-aluno --timeout=300s
kubectl wait --for=condition=ready pod -l app=horario -n app-namespace-aluno --timeout=300s

# Deploy do nginx (reverse proxy)
echo "Fazendo deploy do nginx..."
kubectl apply -f nginx-deployment.yaml

# Aguardar nginx ficar pronto
echo "Aguardando nginx ficar pronto..."
kubectl wait --for=condition=ready pod -l app=nginx -n app-namespace-aluno --timeout=300s

echo ""
echo "✅ Deploy concluído!"
echo ""
echo "📊 Status dos recursos:"
kubectl get all -n app-namespace-aluno

echo ""
echo "🌍 Para acessar a aplicação:"
echo "   Opção 1 - Port Forward:"
echo "   kubectl port-forward service/nginx-service 8080:80 -n app-namespace-aluno"
echo "   Depois acesse: http://localhost:8080"
echo ""
echo "   Opção 2 - LoadBalancer (se suportado):"
echo "   kubectl get service nginx-service -n app-namespace-aluno"
echo ""
echo "   Opção 3 - Ingress (se habilitado):"
echo "   Adicione '127.0.0.1 university.local' ao arquivo hosts"
echo "   Depois acesse: http://university.local"
echo ""
echo "🔗 Endpoints disponíveis:"
echo "   /boletim/ - Sistema de Boletim"
echo "   /diario/ - Sistema de Diário"
echo "   /documentos/ - Sistema de Documentos"
echo "   /horario/ - Sistema de Horário"