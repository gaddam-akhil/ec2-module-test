module "ec2-instance-test" {
    source = "../terraform-aws-instance"
    #project = "roboshop"
    project = var.project_name
    environment = var.env
    instance_type = "t3.micro"
    ami_id = data.aws_ami.amidevops.id
    sg_ids = var.sg_ids
    tags = {
        Name = "${var.project_name}-${var.env}-${var.component}"
        Component = var.component
    }
}