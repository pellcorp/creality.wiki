You need to join the beta programme to get access to https://github.com/Cartographer3D/Carto_TAP

Trying to following the instructions for setting up Carto TAP is going to lead nowhere good on a K1.   There is no point trying to use the GH client, even if you compile it yourself using MIPS, as it still does not work, but really its not required.

## Generate Classic Token

Instead you can just generate a classic token, start from here:

https://github.com/settings/tokens

Generate a classic token and in Select scopes select all of repo and admin:org read:org, it should look like this:

![image](https://github.com/user-attachments/assets/12259dcc-175e-45c8-acb6-47a5c078619a)

Generate the token and you get this back, don't click off this page as you can't see the token again after you do:
![image](https://github.com/user-attachments/assets/6fdcd03c-7790-4d21-b3d9-28da5a99546d)

## Clone Repo

And then do this clone:

```
cd /usr/data
git clone "https://pellcorp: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@github.com/Cartographer3D/Carto_TAP.git"
```

Do **not** run the install.sh, its not required, numpy is already installed into klippy-env, it is slightly older than the minimum, but it should still work fine:

```
root@K1-2EDB /root [#] /usr/share/klippy-env/bin/pip3 freeze
aenum==3.1.0
cffi==1.13.1
ConfigUpdater==3.2
cryptography==2.8
cycler==0.10.0
greenlet==0.4.15
Jinja2==2.11.3
kiwisolver==1.1.0
lmdb==0.97
MarkupSafe==1.1.1
matplotlib==2.2.3
numpy==1.16.4
Pillow==7.0.0
pycparser==2.19
pycurl==7.44.1
pyparsing==2.4.2
pyserial==3.4
python-dateutil==2.8.1
six==1.14.0
streaming-form-data==1.8.1
virtualenv==15.1.0
wrapt==1.12.1
```
