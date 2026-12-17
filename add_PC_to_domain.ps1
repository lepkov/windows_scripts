param(
    [string]$DomainName = "lepkov.ru"
)

# Prompt for a domain admin credential; never store plaintext passwords in scripts.
$Credential = Get-Credential -Message "Domain admin credential for $DomainName"

# Join the server to the domain.
Add-Computer -DomainName $DomainName -Credential $Credential -Restart
