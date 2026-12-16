# Nova r8 Hare bindings

## Table of Contents
- [Description](#description)
- [Install](#install)
- [Uninstall](#uninstall)
- [Usage](#usage)
- [References](#references)
- [Maintainers](#maintainers)
- [Contributing](#contributing)

## Description
This library comprises Hare bindings for the [Nova r8][nova-r8] game engine.

## Install
1. Adhere to the installation guidelines for installing the essential [Nova r8][nova-r8] library.
2. Clone this repository and install using the Makefile.
```bash
$ git clone git@github.com:klahr/nova-r8-hare
$ cd nova-r8-hare
$ sudo make install
```

## Uninstall
1. Execute the following command to thoroughly uninstall this library along with its associated header files.
```bash
$ cd nova-r8-hare
$ sudo make uninstall
```

## Usage
Create a new directory with a file named `main.ha`.
```bash
$ mkdir my-game
$ cd my-game
$ touch main.ha
```
Add the following content to the `main.ha` file to instantiate a blank window.
```hare
use nova;

export fn main() void = {
	nova::Game_Init();

	for (nova::Game_Run()) {
		continue;
	};

	nova::Game_Shutdown();
};
```
#### Build:
```bash
$ hare build -o my-game -lnova-r8 main.ha
```
#### Run:
```bash
$ ./my-game
```


## References
Refer to the [Nova r8][nova-r8] project for comprehensive references.

## Maintainers
[~klahr](https://github.com/klahr)

## Contributing
We enthusiastically encourage and welcome contributions.

[nova-r8]: https://github.com/klahr/nova-r8