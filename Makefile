INSTALL_DIR = /usr/src/hare/third-party/nova
SOURCE_DIR = ./nova

install:
	@echo "Installing to $(INSTALL_DIR)"
	@install -d $(INSTALL_DIR)
	@install -m 644 -t $(INSTALL_DIR) $(SOURCE_DIR)/*

uninstall:
	@echo "Uninstalling from $(INSTALL_DIR)"
	@rm -rf $(INSTALL_DIR)

.PHONY: install uninstall
