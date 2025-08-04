#!/bin/bash
#echo 'echo '\''export PS1="\[\e]0;\u@ssl-proxy: \w\a\]\[\033[01;31m\]\u\[\033[01;36m\]@\[\033[01;34m\]ssl-proxy \[\033[01;33m\]\w \[\033[01;35m\]$ \[\033[00m\]"'\'' >> ~/.bashrc'

podman exec ssl-proxy sh -c 'echo "export PS1=\"\[\e]0;\u@ssl-proxy: \w\a\]\[\033[01;31m\]\u\[\033[01;36m\]@\[\033[01;34m\]ssl-proxy \[\033[01;33m\]\w \[\033[01;35m\]$ \[\033[00m\]\"" >> /root/.bashrc'
