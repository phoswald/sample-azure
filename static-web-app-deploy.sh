#!/bin/bash
npx @azure/static-web-apps-cli deploy ./static-web-app \
  --deployment-token "$(terraform output -raw static_web_app_deployment_token)" \
  --env production
