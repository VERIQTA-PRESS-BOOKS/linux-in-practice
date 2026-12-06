# Set up a Linux lab on AWS

Use this route if you want to run Linux on a cloud machine instead of creating a VM on your computer. **Amazon EC2** runs the machine. An **Amazon Machine Image**, or **AMI**, is the starting operating system. You select an AMI in AWS and launch an instance from it. The file you download to your computer during setup is the SSH private key.

Use **Ubuntu Server 24.04 LTS** for the main exercises. Keep a local VM for exercises that require an installer console, spare disks, private networking between lab machines, or recovery options you haven't set up in AWS.

## Create your account and check costs

1. Follow [AWS account sign-up](https://docs.aws.amazon.com/accounts/latest/reference/sign-up-for-aws.html). Complete the contact, verification, and payment steps AWS presents. Check which plan you are selecting before you continue. If an organization provides your AWS lab, sign in through the access it gives you.
2. Set up multi-factor authentication for your account. On a standard AWS account, secure the root sign-in and use a separate authorized identity for everyday lab work.
3. Open **Billing and Cost Management**. Check your plan, credits, and expected costs. Set a budget alert before you launch. An alert can warn you about spending. Read the plan terms and review compute, storage, public IPv4, and any Marketplace software charges before proceeding. Use a local VM if you prefer to avoid cloud charges.

[AWS billing and cost tools](https://docs.aws.amazon.com/cost-management/latest/userguide/what-is-costmanagement.html) · [EC2 pricing](https://aws.amazon.com/ec2/pricing/)

## Launch Ubuntu on EC2

1. Open the [EC2 console](https://console.aws.amazon.com/ec2/). Choose a Region in the console and keep it selected throughout the exercise. Open **Instances → Launch instances** and name the machine `linux-practice-ubuntu`.
2. Under **Application and OS Images**, choose Ubuntu and select **Ubuntu Server 24.04 LTS** from Canonical. Choose **64-bit (x86)** with a compatible x86 instance type, or **64-bit (Arm)** with a compatible Arm type. The architecture of your own computer does not determine the cloud instance architecture.
3. Under **Key pair**, choose **Create new key pair**. Name it `linux-practice`, select the `.pem` format for OpenSSH, and download it. Move it to a private folder. Keep the private key on your computer.
4. Under **Network settings**, use a VPC and subnet authorized for your lab. For the direct SSH route below, the subnet needs an internet route and your instance needs a public IPv4 address. Set the security group to allow inbound **SSH on TCP 22** from **My IP** only. Add no web or database rules for this setup. If your lab gives you a private connection method, use that method and keep the instance private.
5. Under **Configure storage**, use a lab-only root volume and verify whether **Delete on termination** is enabled for it. Check the selected AMI, instance type, and potential charges in the summary. Choose **Launch instance**.

[AWS launch wizard](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-instance-wizard.html)

## Connect from your computer

1. In **EC2 → Instances**, select your instance. Wait for it to run and pass its status checks. Choose **Connect → SSH client**. The console shows the command and address for your instance. Use the account name for your image. For Ubuntu, it is normally `ubuntu`.
2. On macOS or Linux, open your local terminal. Change to the folder where you saved the private key and run `chmod 400 linux-practice.pem` if that's the filename you chose. On Windows, use PowerShell with OpenSSH and follow the Windows key-permission instructions in [AWS SSH prerequisites](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connection-prereqs-general.html) if SSH rejects the key permissions.
3. Before accepting a first-time SSH host key, compare the fingerprint displayed by SSH with the instance's host fingerprint from the AWS console. Under **Actions → Monitor and troubleshoot → Get system log**, look for the SSH host key fingerprints and match the key type shown by your client. If you cannot verify it, pause and consult the AWS connection guide.
4. Run the command from the **SSH client** tab. Use your actual key file and instance address. It will look something like this:

```text
ssh -i linux-practice.pem ubuntu@YOUR_INSTANCE_PUBLIC_DNS
```

After you connect, run these commands at the Linux prompt:

```bash
whoami
hostname
pwd
cat /etc/os-release
uname -m
sudo -v
```

Look for Ubuntu **24.04** and the architecture you picked. Your SSH window is now your Linux terminal. Continue with [Copy the practice files](START-HERE.md#copy-the-practice-files).

[AWS SSH connection guide](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect-to-linux-instance.html)

## Optional Rocky Linux 9 or Red Hat Enterprise Linux 9

Choose Ubuntu for the main course. For a separate comparison lab, create another disposable instance using the same launch steps with a different image:

- **Rocky Linux 9.** Under **Browse more AMIs → AWS Marketplace AMIs**, look for [Rocky Linux 9 (Official) - x86_64](https://aws.amazon.com/marketplace/pp/prodview-ygp66mwgbl2ii) from Rocky Linux. Choose a matching x86 instance type and check the terms and pricing before subscribing. Use `rocky` for the linked official image. For another architecture, verify the publisher, version, architecture, and login name on the listing before launching.
- **Red Hat Enterprise Linux 9 (RHEL 9).** Look for a Red Hat-provided RHEL 9 image. Review the licensing and price shown for that image before launching. Red Hat’s instructions use `ec2-user` for the default login. Use RHEL for separate comparison practice and check the matching Red Hat documentation when packages or services differ. [Red Hat’s RHEL 9 EC2 guide](https://docs.redhat.com/en-us/documentation/red_hat_enterprise_linux/9/html/deploying_rhel_9_on_amazon_web_services/assembly_deploying-a-virtual-machine-on-aws_cloud-content-aws)

On either comparison instance, read `/etc/os-release` before following any distribution-specific exercise.

## Finish your cloud lab

Save your notes somewhere private. When you're finished and have saved anything you need, choose **Instance state → Terminate instance** for the disposable lab machine. Confirm that you selected the correct instance. Check for lab volumes, snapshots, or public IP resources you kept and remove those you no longer need. If you subscribed to a Marketplace product for this lab, review its subscription separately. Check **Billing and Cost Management** for remaining charges.

[AWS Marketplace launch and subscription guide](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/launch-marketplace-console.html)
