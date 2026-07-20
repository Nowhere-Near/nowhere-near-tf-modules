data "aws_acm_certificate" "nowhere_near_site_cert" {
  domain = var.acm_cert_domain
}