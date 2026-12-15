# Trivy ignore policy for setup-devcontainer-image-scan.yml.
#
# linux-libc-dev only ships kernel header files. A container runs on the
# host's kernel, so kernel CVEs Ubuntu files against this package never apply
# inside the image, yet they made up over 95% of the scan's findings and kept
# the job red every week.
package trivy

import rego.v1

default ignore := false

ignore if {
	input.PkgName == "linux-libc-dev"
}
