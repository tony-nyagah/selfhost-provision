UV = uv run --env-file .env
ANSIBLE = $(UV) ansible
PLAYBOOK = $(UV) ansible-playbook

BOOTSTRAP = playbooks/bootstrap.yml
FACTS = playbooks/facts.yml

.DEFAULT_GOAL := help

.PHONY: help ping facts lint syntax check bootstrap hostname packages

help:
	@echo "Available commands:"
	@echo "  make ping       Test SSH connectivity"
	@echo "  make facts      Display server information"
	@echo "  make lint       Run Ansible lint"
	@echo "  make syntax     Validate bootstrap syntax"
	@echo "  make check      Preview configuration changes"
	@echo "  make bootstrap  Bootstrap the server"
	@echo "  make hostname   Configure hostname"
	@echo "  make packages   Install essential packages"

ping:
	$(ANSIBLE) oracle -m ansible.builtin.ping

facts:
	$(PLAYBOOK) $(FACTS)

lint:
	$(UV) ansible-lint playbooks/ roles/

syntax:
	$(PLAYBOOK) $(BOOTSTRAP) --syntax-check

check:
	$(PLAYBOOK) $(BOOTSTRAP) --check --diff

bootstrap:
	$(PLAYBOOK) $(BOOTSTRAP)

hostname:
	$(PLAYBOOK) $(BOOTSTRAP) --tags hostname

packages:
	$(PLAYBOOK) $(BOOTSTRAP) --tags packages