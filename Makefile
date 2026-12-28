.DEFAULT_GOAL := preview

#help: @ List available tasks on this project
help:
	@echo "user tasks:"
	@grep -E '[a-zA-Z\.\-]+:.*?@ .*$$' $(MAKEFILE_LIST)| tr -d '#' | awk 'BEGIN {FS = ":.*?@ "}; {printf "\t\033[32m%-30s\033[0m %s\n", $$1, $$2}'
	@echo

#preview: @ Start the Hugo server and update as changes are made
preview:
	hugo server -D --bind 0.0.0.0

#build: @ Build the website to /ppublic
build:
	hugo