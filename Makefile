.PHONY: help fmt validate test clean

help:
	@echo "Available commands:"
	@echo "  make fmt       - Check Terraform formatting recursively"
	@echo "  make validate  - Validate root module and examples/complete"
	@echo "  make test      - Run pytest validation suite"
	@echo "  make clean     - Remove local Terraform and Python cache files"

fmt:
	terraform fmt -check -recursive

validate:
	terraform init -backend=false -input=false && terraform validate
	cd examples/complete && terraform init -backend=false -input=false && terraform validate

test:
	pytest -v

clean:
	rm -rf .terraform examples/complete/.terraform .pytest_cache __pycache__ tests/__pycache__
	find . -type f -name "*.pyc" -delete
