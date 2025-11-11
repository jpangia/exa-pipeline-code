run the following in the 

```bash
#!/bin/bash
export version=1.90
docker build -t jpangia/$(basename $(pwd)):$version$ .
docker push jpangia/$(basename $(pwd)):$version
```