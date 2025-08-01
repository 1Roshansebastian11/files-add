curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo   "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo docker run hello-world
sudo dpkg -i ./containerd.io_<version>_<arch>.deb   ./docker-ce_<version>_<arch>.deb   ./docker-ce-cli_<version>_<arch>.deb   ./docker-buildx-plugin_<version>_<arch>.deb   ./docker-compose-plugin_<version>_<arch>.deb
sudo service docker start
sudo docker run hello-world
docker run -it ubuntu bash
docker --version
sudo systemctl status docker
nano dockerfile
nano app.py
docker build -t my-python-app .
sudo docker build -t my-python-app .
docker run my-python-app
sudo docker run my-python-app
cat app.py
sudo apt update
sudo apt install docker-compose-plugin
nano docker-compose.yml
sudo su -
docker compose -t up
docker compose -d up
docker compose up -d
nano docker-compose.yml
docker compose up -d
docker compose config
sudo docker compose up -d
nano docker-compose.yml
sudo docker compose up -d
docker run -it --name test-container   -v /home/user/shared-data:/container-data   ubuntu bash
sudo docker run -it --name test-container   -v /home/user/shared-data:/container-data   ubuntu bash
ls /container-datadata
ls /container-data
sudo mkdir -p /home/user/shared-data
echo "Hello from host!" | sudo tee /home/user/shared-data/hostfile.txt
sudo docker run -it --name test-container   -v /home/user/shared-data:/container-data   ubuntu bash
sudo docker rm -f test-container
sudo docker run -it --name test-container   -v /home/user/shared-data:/container-data   ubuntu bash
ls /home/user/shared-data
at /home/user/shared-data/containerfile.txt
cat /home/user/shared-data/containerfile.txt
echo "This is a new file from host" > /home/user/shared-data/newfile.txt
sudo echo "This is a new file from host" > /home/user/shared-data/newfile.txt
echo "This is a new file from host" | sudo tee /home/user/shared-data/newfile.txt
ls /home/user/shared-data
sudo docker exec -it test-container ls /container-data
sudo docker start test-container
sudo docker ps -a
sudo docker exec -it test-container ls /container-data
sudo docker cp /home/user/shared-data/hostfile.txt test-container:/root/
sudo docker exec -it test-container ls /root/
sudo docker exec -it test-container cat /root/hostfile.txt
sudo docker cp /path/on/host test-container:/path/in/container
docker ps
docker ps -a
sudo docker ps -a
sudo docker exec -it nginx_proxy
sudo docker exec -it nginx_proxy sh
docker cp nginx_proxy:/tat .
sudo docker cp nginx_proxy:/tat .
sudo usermod-ag docker $USER
sudo usermod -aG docker $USER
sudo docker cp nginx_proxy:/tat .
docker cp nginx_proxy:/tat .
ipconfig
ifconfig
vagrant -version
sudo apt update && sudo apt upgrade -y
sudo apt install -y curl gnupg software-properties-common
curl -O https://releases.hashicorp.com/vagrant/2.4.0/vagrant_2.4.0-1_amd64.deb
sudo apt install ./vagrant_2.4.0-1_amd64.deb
wget -O- https://apt.releases.hashicorp.com/gpg   | gpg --dearmor   | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
  https://apt.releases.hashicorp.com \
  $(lsb_release -cs) main"   | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
sudo apt install vagrant
vagrant --version
sudo apt update && sudo apt upgrade -y
sudo swapoff -a
sudo sed -i '/ swap / s/^\(.*\)$/#\1/' /etc/fstab
sudo apt update && sudo apt install -y apt-transport-https ca-certificates curl gnupg lsb-release
sudo apt update
sudo apt install -y containerd
sudo mkdir -p /etc/containerd
sudo containerd config default | sudo tee /etc/containerd/config.toml
sudo nano /etc/containerd/config.toml
sudo systemctl restart containerd
systemctl status containerd.service -l
journalctl -xeu containerd.service --no-pager | tail -n 50
sudo mv /etc/containerd/config.toml /etc/containerd/config.toml.bak
sudo containerd config default | sudo tee /etc/containerd/config.toml
sudo nano /etc/containerd/config.toml
udo systemctl daemon-reload
sudo systemctl daemon-reload
sudo systemctl restart containerd
sudo systemctl status containerd
sudo ctr version
sudo ctr images ls
sudo ctr images pull docker.io/library/nginx:latest
sudo ctr images ls
kubectl -version
sudo snap kubectl
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
curl -LO https://dl.k8s.io/release/v1.33.0/bin/linux/arm64/kubectl
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
chmod +x kubectl
mkdir -p ~/.local/bin
mv ./kubectl ~/.local/bin/kubectl
kubectl version --client
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/
kubectl version --client
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gnupg
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.33/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
sudo chmod 644 /etc/apt/keyrings/kubernetes-apt-keyring.gpg 
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.33/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo chmod 644 /etc/apt/sources.list.d/kubernetes.list   # helps tools such as command-not-found to work correctly
sudo apt-get update
sudo apt-get install -y kubectl
kubectl version --client
minikube dashboard
minikube start
minikube dashboard
minikube start
minikube dashboard
kubectl get pods
nano multi-container-pod.yaml
kubectl apply -f multi-container-pod.yaml
kubectl get pods
kubectl expose pod multi-container-pod --name=multi-container-service --type=NodePort --port=80 --target-port=80
kubectl apply -f multi-container-pod.yaml
nano multi-container-pod.yaml
kubectl delete pod multi-container-pod
kubectl apply -f multi-container-pod.yaml
kubectl get pods
kubectl expose pod multi-container-pod --port=80 --target-port=80
kubectl get pods
kubectl apply -f multi-container-pod.yaml
kubectl get pods
nano multi-container-pod.yaml
kubectl apply -f multi-container-pod.yaml
kubectl get pods
nano multi-container-pod.yaml
kubectl describe pod multi-container-pod
nano multi-container-service.yaml
kubectl apply -f multi-container-service.yaml
kubectl get svc
minikube ip
kubectl get pods
minikube service multi-container-service
minikube service multi-container-service --url
minikube tunnel
kubectl edit svc multi-container-service
kubectl delete svc multi-container-service
nano multi-container-service.yaml
kubectl apply -f multi-container-service.yaml
minikube tunnel
kubectl get svc
minikube tunnel
kubectl get svc multi-container-service
minikube service multi-container-service
nano multi-container-service.yaml
nano multi-container-pod.yaml
nano multi-container-service.yaml
kubctl apply -f multi-container-service.yaml 
kubectl apply -f multi-container-service.yaml 
kubectl get pods
minikube dashboard
minikube start
minikube dashboard
nano multi-container-service.yaml
nano multi-container-pod.yaml
kubectl cluster
minikube logs --file=logs.txt
cat logs.txt | less
minikube logs | grep -i "error"
kubectl cluster-info
minikube status
kind version
minikube start
minikube stop
minikube start
minikube stop
minikube delete --all --purge
minikube config set memory 4096
minikube config set cpus 4
minikube start --driver=docker --kubernetes-version=stable
kubectl get nodes
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --type=NodePort --port=80
kubectl get pods
kubectl describe pod nginx-5869d7778c-b645d
minikube status
minikube dashboard
kubectl logs nginx-redis-pod -c
kubectl get pods
nano multi-container-pod.yaml
nano multi-container-service.yaml
kubectl get pods
kubectl cluster-info
kubectl exec -it nginx-5869d7778c-b645d -- bash
nano multi-container-pod.yaml
kubectl exec -it nginx-5869d7778c-b645d -c multi-container-pod
kubectl exec -it nginx-5869d7778c-b645d -c multi-container-pod -- /bin/sh
kubectl get pods
nano multi-container-pod.yaml
kubectl exec -it nginx-container
nano multi-container-pod.yaml
kubectl exec -it nginx-container -c multi-container-pod
kubectl exec -it multi-container-pod -c busybox-container -- sh
kubectl exec -it multi-container-pod -c nginx-container -- sh
kubectl exec -it nginx-5869d7778c-b645d -- sh
kubectl exec -it nginx-5869d7778c-b645d -- bash
kubectl port-forward nginx-5869d7778c-b645d 8080:80
nano multi-container-pod.yaml
kubectl apply -f namespace.yaml
kubectl apply -f multi-container-pod.yaml
nano multi-container-pod.yaml
kubectl apply -f multi-container-pod.yaml
nano multi-container-pod.yaml
kubectl get pods -n my-namespace
nano multi-container-pod.yaml
kubectl get namespaces
kubectl get pods -n my-namespace
kubectl exec -it multi-container-pod -n my-namespace -c busybox-container -- sh
kubectl exec -it multi-container-pod -n my-namespace -c busybox-container -- bash
kubectl exec -it multi-container-pod -n my-namespace -c busybox-container -- sh
kubectl logs multi-container-pod -n my-namespace -c busybox-container
exit
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          sudo nano hello
ls -l
sudo chmod +x hello
/hello
sudo nano devops
sudo chmod +x devops
./devops
sudo nano .gt
sudo chmod +x .gt
./.gt
sudo nano .gt
sudo chmod +x .gt
./.gt
sudo nano .amg
sudo chmod +x .amg
./.amg
sudo chmod +x .amg
./.amg
sudo nano .amg
sudo chmod +x .amg
./.amg
sudo nano .amg
./.amg
sudo nano .amg
./.amg
sudo nano .amg
./.amg
sudo nano .amg
./.amg
sudo nano .amg
./.amg
sudo nano .amg
./.amg
sudo nano .amg
./.amg
sudo nano .amg
sudo apt update
cal
sudo apt install ncal
cal
sudo nano .amg
./.amg
sudo nano .amg
sudo chmod +x .amg
./.amg
sudo nano .amg
./.amg
cat /pwd
cat /etc/passwd
u name
uname
last
sudo quotacheck
sudo quotacheck -cug /home
sudo apt update && sudo apt install quota -y
sudo nano /etc/fstab
sudo quotaheck -cum /home
sudo quotacheck -cum /home
/dev/sda1 /home ext4 defaults,usrquota,grpquota 0 2
/dev/sda1  /home  ext4  defaults,usrquota,grpquota 0 2
/dev/sda1  /home  ext4  defaults,usrquota,grpquota  0  2
/dev/sda1  /home  ext4  defaults,usrquota,grpquota 0 2
sudo /dev/sda1  /home  ext4  defaults,usrquota,grpquota 0 2
sudo edquota -u <username>
sudo edquotaon -v /home
user _quotas {
shut downnow
shutdown now
kubectl cluster-info
minikube start
kubectl cluster-info
kubectl component status
kubectl cs
kubectl get componentstatuses
kubeadm version
sudo apt update && sudo apt install -y apt-transport-https ca-certificates curl
sudo curl -fsSLo /etc/apt/keyrings/kubernetes-apt-keyring.gpg https://pkgs.k8s.io/core:/stable:/v1.30/deb/Release.key
echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.30/deb/ /" | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt update
sudo apt install -y kubelet kubeadm kubectl
sudo apt update && sudo apt install -y apt-transport-https ca-certificates curl gpg
sudo rm -f /etc/apt/sources.list.d/kubernetes.list
sudo rm -f /etc/apt/keyrings/kubernetes-apt-keyring.gpg
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.30/deb/Release.key   | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.30/deb/ /"   | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt update
sudo apt install -y kubelet kubeadm kubectl
sudo apt-mark hold kubelet kubeadm kubectl
kubeadm version
sudo kubeadm reset -f
sudo systemctl stop kubelet
sudo systemctl stop docker 
sudo rm -rf /etc/cni/net.d
sudo iptables -F && sudo iptables -t nat -F && sudo iptables -t mangle -F && sudo iptables -X
sudo systemctl start docker
sudo kubeadm config images pull
cat /etc/fstab
kubectl get pods -n calico-system
minikube start
kubectl get pods -n calico-system
sudo kubeadm reset
sudo kubeadm init --pod-network-cidr=10.10.0.0/16
# Install Tigera Operator
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/tigera-operator.yaml
# Install default Calico configuration
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/custom-resources.yaml
kubectl get pods -n calico-system
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/tigera-operator.yaml
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/custom-resources.yaml
kubectl get pods -n calico-system
kubectl get nodes
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/tigera-operator.yaml
kubectl get pods -n tigera-operator
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/custom-resources.yaml
kubectl get pods -n calico-system
kubectl get installation.operator.tigera.io -o yaml
kubectl get nodes
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/tigera-operator.yaml
kubectl get pods -n tigera-operator
kubectl get installation.operator.tigera.io -o wide
kubectl describe installation.operator.tigera.io default
kubectl logs -n tigera-operator -l k8s-app=tigera-operator
kubectl get ns calico-system
kubectl cluster-info dump | grep -m 1 cluster-cidr
kubectl logs -n tigera-operator -l k8s-app=tigera-operator
kubectl delete installation.operator.tigera.io default
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/custom-resources.yaml
kubectl get installation.operator.tigera.io
kubectl get apiservers.operator.tigera.io
kubectl get goldmanes.operator.tigera.io
kubectl get whiskers.operator.tigera.io
kubectl describe installation.operator.tigera.io default
kubectl describe apiservers.operator.tigera.io default
kubectl logs -n tigera-operator -l k8s-app=tigera-operator
kubectl delete installation.operator.tigera.io default
kubectl delete apiservers.operator.tigera.io default
kubectl delete goldmanes.operator.tigera.io default
kubectl delete whiskers.operator.tigera.io default
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/custom-resources.yaml
kubectl get pods -n calico-system
kubectl logs -n tigera-operator -l k8s-app=tigera-operator
kubectl describe installation.operator.tigera.io default
kubectl apply -f default-ippool.yaml
nano default-ippool.yaml
kubectl apply -f default-ippool.yaml
kubectl get pods -n calico-system
kubectl describe installation.operator.tigera.io default
kubectl get pods -n calico-system
kubectl get pods -n calico-system -o wide
kubectl describe pod calico-node-jlrkz -n calico-system
kubectl logs calico-node-jlrkz -n calico-system --all-containers=true
kubectl cluster-info dump | grep -m 1 cluster-cidr
kubeadm version
kubectl version --client
kubelet --version
kubectl version --client
kubelet --version
kubeadm version
sudo kubeadm init --pod-network-cidr=192.168.0.0/16
sudo kubeadm reset -f
sudo systemctl stop kubelet
sudo systemctl stop containerd
sudo rm -rf /etc/cni/net.d
sudo rm -rf /var/lib/etcd
sudo rm -rf /var/lib/cni
sudo systemctl start containerd
sudo kubeadm init --pod-network-cidr=192.168.0.0/16
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
kubectl get nodes
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/calico.yaml
kubectl get nodes
minikube stop
minikube delete
sudo kubeadm reset -f
sudo systemctl stop kubelet
sudo systemctl stop containerd
sudo rm -rf /etc/cni/net.d /var/lib/cni /var/lib/etcd /etc/kubernetes
sudo systemctl start containerd
sudo kubeadm init --pod-network-cidr=192.168.0.0/16
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/calico.yaml
kubectl get nodes
kubectl get pods -n calico-system
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/calico.yaml
kubectl get pods -n calico-system
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/calico.yaml
kubectl get pods -n calico-system -w
kubectl get nodes
kubectl get pods -n calico-system -w
kubectl describe pod <pod-name> -n calico-system
kubectl get pods -n calico-system
kubectl get ns
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/calico.yaml
kubectl get ns
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/calico.yaml
kubectl get ns
kubectl get pods -n calico-system
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/calico.yaml
kubectl get ns
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.30.2/manifests/calico.yaml
kubectl get ns
kubectl get pods -n kube-system -o wide
kubectl get nodes -o wide
kubectl get pods -n kube-system | grep calico
kubectl run test-pod --image=busybox --restart=Never -- sleep 3600
kubectl exec -it test-pod -- ping 8.8.8.8
kubectl get pods -o wide
kubectl get ippools.crd.projectcalico.org
kubectl describe pod test-pod
kubectl logs -n kube-system -l k8s-app=calico-node
kubectl get nodes -o wide
kubectl taint nodes ubuntu node-role.kubernetes.io/control-plane:NoSchedule-
kubectl delete pod test-pod
kubectl taint nodes ubuntu node-role.kubernetes.io/control-plane:NoSchedule-
kubectl run test-pod --image=busybox --restart=Never -- sleep 3600
kubectl get pods -o wide
kubectl exec -it test-pod -- ping 8.8.8.8
kubectl exec -it test-pod -- nslookup google.com
kubectl exec -it test-pod -- wget -qO- http://example.com
kubectl exec -it test-pod -- nslookup google.com
kubectl exec -it test-pod -- wget -qO- https://example.com
kubectl exec -it test-pod -- wget -qO- http://google.com
kubectl exec -it test-pod -- apk add --no-cache curl
kubectl exec -it test-pod -- curl -I https://www.google.com
kubectl exec -it test-pod -- nslookup example.com
kubectl exec -it test-pod -- sh -c "wget -qO- http://google.com || echo 'HTTP test failed'"
kubectl run net-debug --image=radial/busyboxplus:curl -i --tty --restart=Never -- sh
kubectl get networkpolicy --all-namespaces
curl -I https://www.google.com
kubectl edit ippools.crd.projectcalico.org default-ipv4-ippool
ls -l $HOME/.kube/config
kubectl cluster-info
kubectl run test-pod --image=busybox --restart=Never -it -- sh
kubectl delete pod test-pod
kubectl run test-pod --image=busybox --restart=Never -it -- sh
kubectl get pods -n kube-system -l k8s-app=kube-dns
kubectl get svc -n kube-system kube-dns
kubectl exec -it test-pod -- cat /etc/resolv.conf
kubectl run dns-test --image=busybox:1.36 --restart=Never -it -- sh
kubectl get svc
kubectl logs -n kube-system -l k8s-app=kube-dns
kubectl exec -n kube-system -it $(kubectl get pod -n kube-system -l k8s-app=kube-dns -o jsonpath='{.items[0].metadata.name}') -- wget -qO- https://10.96.0.1:443 --no-check-certificate
kubectl exec -n kube-system -it $(kubectl get pod -n kube-system -l k8s-app=kube-dns -o jsonpath='{.items[0].metadata.name}') -- sh -c "apk add --no-cache busybox-extras && ping -c 4 10.96.0.1"
kubectl run net-test --image=busybox:1.36 --restart=Never -it -- sh
kubectl get pods -n kube-system | grep -E 'calico|flannel|weave|cni'
kubectl run api-test --image=busybox:1.36 --restart=Never -it -- sh
wget -qO- https://10.96.0.1:443 --no-check-certificate
kubectl get pods -n kube-system -l k8s-app=kube-proxy -o wide
kubectl logs -n kube-system kube-proxy-89bws
kubectl get cm -n kube-system kube-proxy -o yaml | grep mode
kubectl patch cm kube-proxy -n kube-system   --type merge   -p '{"data":{"mode":"iptables"}}'
kubectl edit cm kube-proxy -n kube-system
kubectl run test --rm -it --image=busybox:1.36 --restart=Never -- wget -qO- https://10.96.0.1:443 --no-check-certificate
kubectl run curl-test --rm -it --image=curlimages/curl --restart=Never --   curl -k https://10.96.0.1:443
kubectl run dns-test --rm -it --image=busybox:1.36 --restart=Never -- nslookup kubernetes.default
kubectl delete pod dns-test --force --grace-period=0
kubectl run dns-test --rm -it --image=busybox:1.36 --restart=Never -- nslookup kubernetes.default
kubectl exec -n kube-system -it $(kubectl get pod -n kube-system -l k8s-app=kube-dns -o jsonpath='{.items[0].metadata.name}') -- sh
kubectl run debug-dns --rm -it --image=busybox:1.36 -n kube-system --restart=Never -- sh
kubectl logs -n kube-system -l k8s-app=kube-proxy
kubectl get cm -n kube-system kube-proxy -o yaml | grep mode
$ kubectl get cm -n kube-system kube-proxy -o yaml | grep mode
Command 'mode:' not found, did you mean:
Try: sudo apt install <deb name>
linux@ubuntu:~$ 
kubectl delete pod -n kube-system -l k8s-app=kube-proxy
sudo iptables -t nat -L KUBE-SERVICES -n | grep 10.96.0.1
curl -k https://10.96.0.1:443
kubectl run curl-test --rm -it --image=curlimages/curl --restart=Never -- \
kubectl run dns-test --rm -it --image=busybox:1.36 --restart=Never -- nslookup kubernetes.default
ubectl exec -n kube-system -it $(kubectl get pod -n kube-system -l k8s-app=kube-dns -o jsonpath='{.items[0].metadata.name}') --   wget -qO- https://10.96.0.1:443 --no-check-certificate
kubectl run net-debug -n kube-system --rm -it --image=wbitt/network-multitool -- bash
kubectl run dns-check --rm -it --image=busybox:1.36 --restart=Never -- sh
kubectl run dnsutils --rm -it --image=infoblox/dnstools --restart=Never -- sh
nslookup kubernetes.default
dig kubernetes.default.svc.cluster.local
kubectl run net-test --rm -it --image=wbitt/network-multitool --restart=Never -- bash
kubectl delete pod net-test --force --grace-period=0
kubectl run net-test --rm -it --image=wbitt/network-multitool --restart=Never -- bash
create cluster using kubeadm
sudo apt update && sudo apt upgrade -y
sudo apt install -y curl apt-transport-https ca-certificates gpg
sudo swapoff -a
sudo sed -i '/ swap / s/^/#/' /etc/fstab
sudo hostnamectl set-hostname master
sudo hostnamectl set-hostname worker1
sudo nano /etc/hosts
cat /etc/hosts
sudo swapoff -a
sudo sed -i '/ swap / s/^\(.*\)$/#\1/' /etc/fstab
cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

sudo modprobe overlay
sudo modprobe br_netfilter
cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward                 = 1
EOF

sudo sysctl --system
sudo apt update && sudo apt install -y ca-certificates curl gnupg lsb-release
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
echo   "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update && sudo apt install -y containerd.io
sudo mkdir -p /etc/containerd
containerd config default | sudo tee /etc/containerd/config.toml
sudo nano /etc/containerd/config.toml
sudo systemctl restart containerd
sudo systemctl enable containerd
sudo systemctl status containerd
kubeadm get nodes -n
kubeadm get nodes 
kubectl get node -n kube-system
kubectl get nodes -o wide
kubectl get nodes
kubeadm token create --print-join-command
kubeadm join 192.168.1.10:6443 --token abcdef.0123456789abcdef --discovery-token-ca-cert-hash sha256:...
sudo hostnamectl set-hostname master
kubeadm token create --print-join-command
sudo kubeadm join 192.168.1.10:6443 --token abcdef.0123456789abcdef --discovery-token-ca-cert-hash sha256:...
kubectl get nodes
kubeadm token create --print-join-command
kubeadm join <MASTER_IP>:6443 --token <token> --discovery-token-ca-cert-hash sha256:<hash>
kubeadm token create --print-join-command
kubeadm join 10.0.2.15:6443 --token nbntwy.ht4mhgd6mhzym19j --discovery-token-ca-cert-hash sha256:bcfa9140028188a40aaa1b491790261cac3bcc98393c4478e574c3f6da94864f
sudo kubeadm join 10.0.2.15:6443 --token nbntwy.ht4mhgd6mhzym19j --discovery-token-ca-cert-hash sha256:bcfa9140028188a40aaa1b491790261cac3bcc98393c4478e574c3f6da94864f
sudo -i
sudo kubeadm reset
--ignore-preflight-errors=FileAvailable,Port-10250
sudo kubeadm join 10.0.2.15:6443 --token nbntwy.ht4mhgd6mhzym19j --discovery-token-ca-cert-hash sha256:bcfa9140028188a40aaa1b491790261cac3bcc98393c4478e574c3f6da94864f
sudo apt install -y curl  # if curl not installed
curl -k https://10.0.2.15:6443
sudo netstat -tuln | grep 6443
sudo ss -tuln | grep 6443
sudo netstat -tuln | grep 6443
sudo ss -tuln | grep 6443
sudo apt update
sudo apt install net-tools
sudo netstat -tuln | grep 6443
sudo docker ps | grep kube-apiserver
sudo crictl ps | grep kube-apiserver
sudo crictl --runtime-endpoint unix:///run/containerd/containerd.sock ps | grep kube-apiserver
sudo systemctl status kubelet
ls /etc/kubernetes/manifests/
sudo journalctl -u kubelet -f
vargrand --version
vagrant
vagrant --version
mkdir centos-dockerhost
cd centos-dockerhost
vagrant init centos/7
nano Vagrantfile
vagrant up
ed
mkdir centos-dockerhost
cd centos-dockerhost
vagrant init centos/7
nano Vagrantfile
vagrant up
VBoxManage --version
systemd-detect-virt
mkdir centos-dockerhost && cd centos-dockerhost
cd centos-dockerhost
nano Vagrantfile
vagrant up
startvm
["startvm", "b7ce0d43-7e57-46dd-bc2e-defdb4caae17", "--type", "headless"]
VBoxManage --version
nano Vagrantfile
vagrant ssh
