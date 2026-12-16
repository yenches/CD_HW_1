#!/usr/bin/env bash
# info.sh — выводит контрольную сумму артефакта
# ВПИШИТЕ пароль и название поля для grep:
PASSWORD="OK32:vadik"

curl -s -u admin:$PASSWORD \
  http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \
  | grep "402dbe680d4f803a0f9ad3f8ad910416858b510579f6ff8a7246aaac41a8ca34" | cut -d'"' -f4 | sort -u
