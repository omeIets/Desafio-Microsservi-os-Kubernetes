# Desafio-Universidade-Kubernetes

Projeto de microserviços simulando o portal de uma universidade, com quatro serviços e Kubernetes para orquestração. Inclui deployments, services, ConfigMaps, Secrets e NGINX como reverse proxy, focando em comunicação segura e organização entre serviços.

## Arquitetura

O projeto consiste em:
- **4 Aplicações**: Boletim, Diário, Documentos e Horário
- **MySQL**: Banco de dados compartilhado
- **NGINX**: Reverse proxy para roteamento
- **Ingress**: Opcional para acesso externo

## Estrutura de Diretórios

```
k8s/
├── namespace.yaml              # Namespace da aplicação
├── mysql-secret.yaml          # Credenciais do MySQL
├── mysql-initdb-configmap.yaml # Configuração inicial do DB
├── mysql-persistent-volume.yaml # Volume persistente
├── mysql.yaml                 # Deployment e Service do MySQL
├── nginx-configmap.yaml       # Configuração do NGINX
├── nginx-deployment.yaml      # Deployment e Service do NGINX
├── boletim-deployment.yaml    # Aplicação Boletim
├── diario-deployment.yaml     # Aplicação Diário
├── documentos.yaml            # Aplicação Documentos
├── horario.yaml               # Aplicação Horário
├── ingress.yaml               # Ingress para acesso externo
└── deploy.sh                  # Script automatizado de deploy
```

## Como usar

As imagens usadas nos deploys estão todas localizadas no Docker Hub, logo não é preciso buildar as imagens dos serviços dos diretórios presentes nesse repositório, porém se for desejado fazer uma cópia local das imagens ou então fazer alguma implementação em cima das imagens base atuais basta rodar o comando:

```bash
./build-images.sh
```

### Deploy Automático
```bash
cd k8s
chmod +x deploy.sh
./deploy.sh
```

### Deploy Manual
```bash
# 1. Criar namespace
kubectl apply -f namespace.yaml

# 2. Aplicar secrets e configmaps
kubectl apply -f mysql-secret.yaml
kubectl apply -f nginx-configmap.yaml
kubectl apply -f mysql-initdb-configmap.yaml

# 3. Deploy do MySQL
kubectl apply -f mysql-persistent-volume.yaml
kubectl apply -f mysql.yaml

# 4. Deploy das aplicações
kubectl apply -f boletim-deployment.yaml
kubectl apply -f diario-deployment.yaml
kubectl apply -f documentos.yaml
kubectl apply -f horario.yaml

# 5. Deploy do NGINX
kubectl apply -f nginx-deployment.yaml

# 6. (Opcional) Deploy do Ingress
kubectl apply -f ingress.yaml
```

## Acesso às Aplicações

### Opção 1: Port Forward
```bash
kubectl port-forward service/nginx-service 8080:80 -n app-namespace-aluno
```
Acesse: http://localhost:8080

### Opção 2: LoadBalancer (se suportado)
```bash
kubectl get service nginx-service -n app-namespace-aluno
```
## Endpoints Disponíveis

- `/` - Página inicial com informações
- `/boletim/` - Sistema de Boletim
- `/diario/` - Sistema de Diário  
- `/documentos/` - Sistema de Documentos
- `/horario/` - Sistema de Horário

## Verificação do Status

```bash
# Ver todos os recursos
kubectl get all -n app-namespace-aluno

# Verificar logs
kubectl logs -l app=nginx -n app-namespace-aluno
kubectl logs -l app=boletim -n app-namespace-aluno

# Verificar configuração do NGINX
kubectl describe configmap nginx-config -n app-namespace-aluno
```
