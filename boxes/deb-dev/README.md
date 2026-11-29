# deb-dev

## Stand up `deb-dev` vm

```sh
$ vagrant up --provision deb-dev
```

## SSH into `deb-dev` vm

```sh
$ vagrant ssh deb-dev
```

## A-side on `bin/` scripts
in the `bin` directory are tools (following 
[GitHub’s “scripts to rule them all” pattern](https://github.com/github/scripts-to-rule-them-all)) that are used to boostrap update and run the `deb-dev` vm.