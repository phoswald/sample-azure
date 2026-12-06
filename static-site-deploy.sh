#!/bin/bash
npx @azure/static-web-apps-cli deploy ./static-site \
  --deployment-token "$(terraform output -raw site_deployment_token)" \
  --env production
