#################################
# ECS CLUSTER
#################################
resource "aws_ecs_cluster" "main" {
  name = "wgate-cluster"
}

#################################
# TASK DEFINITIONS
#################################

# ACS TASK
resource "aws_ecs_task_definition" "acs" {
  family                   = "acs-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"

  cpu    = "512"
  memory = "1024"

  execution_role_arn = var.execution_role

  container_definitions = jsonencode([
    {
      name  = "acs"
      image = "nginx"  # replace later with ECR image

      portMappings = [
        {
          containerPort = 9000
          hostPort      = 9000
        }
      ]
    }
  ])
}

# BENGINE TASK
resource "aws_ecs_task_definition" "bengine" {
  family                   = "bengine-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"

  cpu    = "512"
  memory = "1024"

  execution_role_arn = var.execution_role

  container_definitions = jsonencode([
    {
      name  = "bengine"
      image = "nginx"

      portMappings = [
        {
          containerPort = 8888
          hostPort      = 8888
        }
      ]
    }
  ])
}

# RISK TASK
resource "aws_ecs_task_definition" "risk" {
  family                   = "risk-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"

  cpu    = "512"
  memory = "1024"

  execution_role_arn = var.execution_role

  container_definitions = jsonencode([
    {
      name  = "risk"
      image = "nginx"

      portMappings = [
        {
          containerPort = 8080
          hostPort      = 8080
        }
      ]
    }
  ])
}

#################################
# ECS SERVICES
#################################

# ACS SERVICE
resource "aws_ecs_service" "acs" {
  name            = "acs-service"
  cluster         = aws_ecs_cluster.main.id
  desired_count   = 2
  launch_type     = "FARGATE"

  task_definition = aws_ecs_task_definition.acs.arn

  network_configuration {
    subnets         = var.subnets
    security_groups = [var.ecs_sg]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.acs_tg
    container_name   = "acs"
    container_port   = 9000
  }
}
logConfiguration = {
  logDriver = "awslogs"
  options = {
    awslogs-group         = "/ecs/acs"
    awslogs-region        = "ap-south-1"
    awslogs-stream-prefix = "ecs"
  }
}

# BENGINE SERVICE
resource "aws_ecs_service" "bengine" {
  name            = "bengine-service"
  cluster         = aws_ecs_cluster.main.id
  desired_count   = 2
  launch_type     = "FARGATE"

  task_definition = aws_ecs_task_definition.bengine.arn

  network_configuration {
    subnets         = var.subnets
    security_groups = [var.ecs_sg]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.bengine_tg
    container_name   = "bengine"
    container_port   = 8888
  }
}
logConfiguration = {
  logDriver = "awslogs"
  options = {
    awslogs-group         = "/ecs/acs"
    awslogs-region        = "ap-south-1"
    awslogs-stream-prefix = "ecs"
  }
}

# RISK SERVICE
resource "aws_ecs_service" "risk" {
  name            = "risk-service"
  cluster         = aws_ecs_cluster.main.id
  desired_count   = 2
  launch_type     = "FARGATE"

  task_definition = aws_ecs_task_definition.risk.arn

  network_configuration {
    subnets         = var.subnets
    security_groups = [var.ecs_sg]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.risk_tg
    container_name   = "risk"
    container_port   = 8080
  }
}
logConfiguration = {
  logDriver = "awslogs"
  options = {
    awslogs-group         = "/ecs/acs"
    awslogs-region        = "ap-south-1"
    awslogs-stream-prefix = "ecs"
  }
}
