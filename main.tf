terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0.0"
    }
  }
}

provider "kubernetes" {
  config_path = "/etc/rancher/k3s/k3s.yaml"
}

resource "kubernetes_deployment" "clinic_app" {
  metadata {
    name = "queuecare-clinic-queue"
  }
  spec {
    replicas = 1
    selector {
      match_labels = {
        app = "queuecare-clinic-queue"
      }
    }
    template {
      metadata {
        labels = {
          app = "queuecare-clinic-queue"
        }
      }
      spec {
        container {
          # ---> CHANGE THIS TO YOUR DOCKER HUB USERNAME <---
          image             = "lakshaywalia666/portfolio-demos:queuecare-clinic-queue-20261011-1"
          name              = "queuecare-clinic-queue"
          image_pull_policy = "Always" 
          
          port {
            container_port = 5000
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "clinic_service" {
  metadata {
    name = "queuecare-clinic-queue-service"
  }
  spec {
    selector = {
      app = "queuecare-clinic-queue"
    }
    port {
      port        = 5000
      target_port = 5000
      node_port   = 30050 
    }
    type = "NodePort"
  }
}