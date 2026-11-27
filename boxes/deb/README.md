# deb(ian)

Base debian box

### FAQ

How to package and reuse?
```shell script
$ vagrant up
$ vagrant package --base deb
```

How to update and rebuild box locally after I've made changes to the Vagrantfile?
```shell script
# make edits
$ vagrant up
$ vagrant package --base deb
$ vagrant box remove deb
$ vagrant box add --name deb /path/to/deb/packgage.box
```
