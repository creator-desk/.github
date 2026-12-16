.PHONY: verify

# The profile links only public repositories of this organization that exist and the design library's site, and carries no email address.
verify:
	./scripts/check-profile.sh
