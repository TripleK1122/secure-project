variable "name" {
  description = "Имя политики SCP"
  type        = string
}

variable "description" {
  description = "Описание политики SCP"
  type        = string
}

variable "policy_json" {
  description = "JSON содержимое SCP"
  type        = string
}

variable "target_ou_id" {
  description = "ID организационной единицы (OU), к которой будет прикреплена SCP"
  type        = string
}
