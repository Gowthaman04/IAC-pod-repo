
package terraform.security

import rego.v1

deny contains msg if {
    some resource in input.resource_changes

    resource.type == "google_compute_firewall"

    resource.change.after.direction == "INGRESS"

    some rule in resource.change.after.allow

    rule.protocol == "tcp"

    "22" in rule.ports

    "0.0.0.0/0" in resource.change.after.source_ranges

    msg := "SSH from the public internet is prohibited."
}
