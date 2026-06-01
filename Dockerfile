FROM nginx:alpine
# AdminLTE 4 is currently served as a set of assets. 
# For a simple 'dashboard' container, we'll use the official release files.
RUN apk add --no-cache curl
RUN curl -L https://github.com/ColorlibHQ/AdminLTE/archive/refs/heads/master.tar.gz -o adminlte.tar.gz &&     tar -xzf adminlte.tar.gz &&     mv AdminLTE-master /usr/share/nginx/html &&     rm adminlte.tar.gz
