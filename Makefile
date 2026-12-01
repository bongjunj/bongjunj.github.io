.PHONY: all build clean serve

all: build

build:
	hugo --cleanDestinationDir

clean:
	rm -rf docs

serve:
	hugo server -D
