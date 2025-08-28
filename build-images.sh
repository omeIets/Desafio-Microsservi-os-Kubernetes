#!/bin/bash

echo "🔨 Buildando novas imagens Docker com as correções..."

# Verificar se estamos usando minikube e configurar Docker daemon
if command -v minikube &> /dev/null; then
    echo "📦 Configurando Docker para usar daemon do Minikube..."
    eval $(minikube docker-env)
fi

# Build das imagens com versão 3.0
echo "🔧 Buildando imagem do Boletim..."
docker build -t omelets/boletim:3.0 ./boletim-service/

echo "🔧 Buildando imagem do Diário..."
docker build -t omelets/diario:3.0 ./diario-service/

echo "🔧 Buildando imagem do Documentos..."
docker build -t omelets/documentos:3.0 ./documentos-service/

echo "🔧 Buildando imagem do Horário..."
docker build -t omelets/horario:3.0 ./horario-service/

echo "✅ Todas as imagens foram buildadas com sucesso!"
echo ""
echo "📋 Imagens criadas:"
docker images | grep omelets | grep 3.0

echo ""
echo "🚀 Agora você pode fazer o deploy com:"
echo "   cd k8s && ./deploy.sh"