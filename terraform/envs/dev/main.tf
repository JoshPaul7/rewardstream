module "messaging" {
  source = "../../modules/messaging"

  name_prefix          = "rewardstream-dev"
  raw_message_delivery = true # must match deploy/local/init.sh

  visibility_timeout_seconds = 30 # processor batch timeout is 25s
  max_receive_count          = 3
}
