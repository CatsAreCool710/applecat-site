# The website of AppleCat

[dev.terrible.fail/applecat](https://dev.terrible.fail/applecat/) has the home page, a section for each version of AppleCat, and the scripts and plugins. AppleCat reads its list of those from there too.

## What it is made of

- **The guides** of each version are in its own repository, and its own help shows them too: `docs/guide` in [applecat.windows](https://github.com/CatsAreCool710/applecat.windows), [applecat.mac](https://github.com/CatsAreCool710/applecat.mac) and [applecat.linux](https://github.com/CatsAreCool710/applecat.linux), and `docs/terminal` in applecat.linux. That one is for the terminal of Linux and of the Mac, and the website shows each its own text.
- **Where the versions differ** is [differences.md](differences.md), here. Its headings are the titles of guides, and each of those guides leads to its part.
- **The commands, settings and variables** come from the program itself, for each version what it has. A setting that isn't in the core is in `settings.tsv` beside the guides.
- **The scripts and plugins** are what is on `dev` of [applecat-scripts](https://github.com/CatsAreCool710/applecat-scripts) and [applecat-plugins](https://github.com/CatsAreCool710/applecat-plugins).
- **The home page and how pages look** are in `tools/AppleCat.Site` of [applecat.core](https://github.com/CatsAreCool710/applecat.core), the program that writes the site.

Pages with the same name in several versions lead to each other, so give the same subject the same name.

Until a version is released, its section has the guides for development builds. After that, those are in a folder `dev` of the section. A version without any guides gets a page that says so, and doesn't hold up the others. For 0.1.0, also set the plugins and scripts in the site workflow to `main`.

## When it is built

The [site workflow](.github/workflows/site.yml) looks every hour whether one of the repositories has something new, and then builds the site. It also does that on pushes here, once a day in any case, and when started by hand. It doesn't matter which repository is pushed first. When a build fails, the site stays as it was, and the next try comes with the next change or the next day.

GitHub turns the hourly look off after 60 days without any commit here, and tells the owner before it does. A commit, or a button on the workflow's page, keeps it on.

[build.sh](build.sh) does the same on your own computer, from checkouts beside each other.

It takes only the packages from NuGet that the lock files of all these repositories name, and only from the place in [nuget.config](nuget.config). When a project and its lock file don't fit together, it stops.

## How it reaches the server

The workflow signs in to the server as `applecat-deploy`, whose key can only run [receive.sh](receive.sh). That unpacks the site into `/srv/applecat-site` and switches the `current` link to it, so nobody gets half of one. `/var/www/dev.terrible.fail/applecat` is a link to `current`.

The key is the secret `SITE_DEPLOY_KEY`, and the server's name and its own key are `SITE_KNOWN_HOSTS`. Both belong to the environment `site`, which only `main` can use. The part of the workflow that builds, and with that runs the code of plugins, never gets them.

## Setting it up

In the nginx location for `/applecat/`, add this line so a missing page has the site's menu and a way back.

```nginx
error_page 404 /applecat/404.html;
```

On the server, as root, with `receive.sh` copied to `/root`:

```sh
useradd --system --create-home --home-dir /srv/applecat-deploy --shell /bin/sh applecat-deploy
install -d -o applecat-deploy -g applecat-deploy -m 755 /srv/applecat-site
install -o root -g root -m 755 /root/receive.sh /usr/local/bin/applecat-site-receive
ln -s /srv/applecat-site/current /var/www/dev.terrible.fail/applecat
```

The key, also for replacing it with a new one:

```sh
ssh-keygen -t ed25519 -N '' -C 'applecat-site workflow' -f /root/applecat-deploy-key
install -d -o applecat-deploy -g applecat-deploy -m 700 /srv/applecat-deploy/.ssh
printf 'command="/usr/local/bin/applecat-site-receive",restrict %s\n' "$(cat /root/applecat-deploy-key.pub)" > /srv/applecat-deploy/.ssh/authorized_keys
chown applecat-deploy:applecat-deploy /srv/applecat-deploy/.ssh/authorized_keys
chmod 600 /srv/applecat-deploy/.ssh/authorized_keys
```

Then, from a computer where the GitHub CLI is signed in, straight into the secrets, and off the server. Set `SERVER` to the server's name first:

```sh
SERVER=irc.example.org
ssh "root@$SERVER" cat /root/applecat-deploy-key | gh secret set SITE_DEPLOY_KEY --env site -R CatsAreCool710/applecat-site
ssh "root@$SERVER" "sed 's/^/$SERVER /' /etc/ssh/ssh_host_ed25519_key.pub" | gh secret set SITE_KNOWN_HOSTS --env site -R CatsAreCool710/applecat-site
ssh "root@$SERVER" rm /root/applecat-deploy-key
```

## Going back

The site before the current one is kept. On the server: `ln -sfn /srv/applecat-site/site.NAME /srv/applecat-site/current`.

## License

GPL, version 3 or later.
