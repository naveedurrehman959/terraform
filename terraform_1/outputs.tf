#output "instance_public_ip" {
 #   value = aws_instance.my-server.public_ip
# #}
# output "instnace_name_tag" {
#     value = local.name_tag
# }
output "workspace_name" {
    value = terraform.workspace
}