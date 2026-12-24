#!/bin/bash

# Añade al fichero /etc/hosts de esta VM los nombres de las demás VM. El plugin
# vagrant-hostmanager solo añade las VM del mismo proyecto Vagrant, pero en el
# equipo anfitrión están las de todos: el Vagrantfile las pasa como argumentos,
# cada una con el formato "IP nombre"

START="## hosts.sh-start"
END="## hosts.sh-end"

# Borrar los nombres añadidos en una ejecución anterior
sed -i "/^$START/,/^$END/d" /etc/hosts

echo "$START" >> /etc/hosts
for entry in "$@"; do
    # El nombre de esta VM ya está en el fichero
    if [ "${entry#* }" != "$(hostname)" ]; then
        echo "$entry" | tee -a /etc/hosts
    fi
done
echo "$END" >> /etc/hosts
