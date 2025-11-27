#!/bin/sh
postconf -e maillog_file='/dev/stdout'
postconf -e myhostname=$HOSTNAME.$SMTP_HOSTNAME_DOMAIN
postconf -e myorigin=$SMTP_HOSTNAME_DOMAIN
postconf -e mydomain=$SMTP_HOSTNAME_DOMAIN
postconf -e inet_interfaces=all
postconf -e inet_protocols=all
postconf -e mydestination="$SMTP_HOSTNAME_DOMAIN,\$myhostname,localhost"
postconf -e mynetworks_style=subnet
postconf -e mynetworks="$SMTP_MYNETWORKS"
postconf -e relay_domains="$SMTP_HOSTNAME_DOMAIN"
postconf -e message_size_limit=102400000
postconf -e mailbox_size_limit=102400000
postconf -e virtual_mailbox_limit=102400000
postconf -e smtpd_discard_ehlo_keywords="silent-discard,dsn"
postconf -e smtp_tls_security_level=may
postconf -e smtpd_recipient_restrictions="permit_sasl_authenticated permit_mynetworks reject_invalid_hostname reject_rbl_client zen.spamhaus.org reject_rbl_client bl.spamcop.net reject_rbl_client rbl.abuse.ro reject_rbl_client dnsbl-1.uceprotect.net reject_rbl_client b.barracudacentral.org check_sender_access"
postconf -e smtpd_sender_restrictions="permit_mynetworks reject_unknown_sender_domain  reject_unknown_address reject_rhsbl_sender dsn.rfc-ignorant.org  permit_sasl_authenticated reject_rbl_client zen.spamhaus.org  reject_rbl_client b.barracudacentral.org"
postconf -e smtpd_relay_restrictions="permit_mynetworks permit_sasl_authenticated defer_unauth_destination"
postconf -e smtp_sasl_password_maps="hash:/var/lib/postfix/password_maps"

echo "*:  nobody" > /etc/postfix/aliases

newaliases


postconf -e "smtpd_milters=inet:localhost:11332"
postconf -e "non_smtpd_milters=inet:localhost:11332"

rspamd -u nobody -f &
/usr/sbin/postfix start-fg
