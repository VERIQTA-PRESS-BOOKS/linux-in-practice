# Verify remote access for the Ubuntu capstone

Use the Ubuntu VM console and an authorized client. Keep the console open through the access checks. In the client commands, replace `veriqta@SERVER` with the actual lab account and private IP address. If the hypervisor uses SSH port forwarding, use its configured host and port. Apply the same endpoint to SSH and SCP.

1. On the VM console, run `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` and record the fingerprint. Compare it to the ED25519 fingerprint presented on the first client connection. Stop if it differs.
2. Generate a client key with the book's `ssh-keygen -t ed25519` command and record where you saved it. Preserve any existing key by choosing a new filename. Keep the private key on the client.
3. Install only the public key for the lab account. On a client with `ssh-copy-id` and a working password login, run `ssh-copy-id -i ~/.ssh/id_ed25519.pub veriqta@SERVER`. Otherwise, use the VM console while signed in as the intended lab account. Run `mkdir -p ~/.ssh` and `chmod 700 ~/.ssh`. Use `nano ~/.ssh/authorized_keys` to append the client's complete public-key line and save. Run `chmod 600 ~/.ssh/authorized_keys`.
4. Open a separate key-authenticated connection. Record the account and hostname. Copy the sample file and compare its SHA-256 digest on the client and server. Substitute the private key path you chose. For a forwarded port, use lowercase `-p` with SSH and uppercase `-P` with SCP.

```bash
ssh -i ~/.ssh/id_ed25519 veriqta@SERVER 'whoami; hostname'
printf '%s\n' 'VERIQTA deployment test' > deployment.txt
scp -i ~/.ssh/id_ed25519 deployment.txt veriqta@SERVER:/tmp/deployment.txt
ssh -i ~/.ssh/id_ed25519 veriqta@SERVER 'sha256sum /tmp/deployment.txt'
```

On a Linux client, run `sha256sum deployment.txt`. On macOS, run `shasum -a 256 deployment.txt`. Compare the two hexadecimal digests. Record the transfer as verified when they match.

After any separate defensive policy change, validate it and repeat the connection from the client before closing the working console. Use the book's recovery steps if that connection fails.
