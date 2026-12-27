Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335311;
	b=LauiwYsLoZC3UVrYHzb2wTio38GVGSjthDEOZnl0Nuox3XGCCgvXqNJE7jQpjaIsmEuz
	 xfAoE02fG4129HZ5bFvMBFj4Hy8FfKmxSezmq07k9Jy7qg6+3ED7hhYZtVOjCzxz81adX
	 bv/HZREAq9T/R8nAjWEkKvmDUxEYMWG4cGepRjRiqCm43HhYGOQLZhxWb4JkhG6o7IXyj
	 0rM/gFohmy7cUL0nlJFTt9Hn1GbK3yoH9Ju7uGmvz7HVVeIDFi8o2HURCy3eJqm1j2uTc
	 WKEOt0u84xFRtwPBhLWVPOvT05qgGvr3hrbA2qe3iLIUE/BFgY+jkFgysisBj/JrcRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335311;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rvJTFDB8byDKMYsT37SyPJY8jTAZK9pgiE/kBRUGQX4=;
	b=xYO/LRkou+pdBe+7mbTK7FTwF3vrZqZJr639YtkV4CU4icY9SQuYmSeDuN0g6J1QBtOz
	 4cycYmj9+YBVWmVZldKSCqu2IFo1oIRX9zy0qkK6UmYclvZ/vzrsRi3/MmbwAs3J7/Cb0
	 Ci+/itHR3eVBY/J6ZD/pSbEtxbq0ws11GiWir6bzSuZqZzQtDMTDmALJdnI79VCuJl6VB
	 gTFwME7TfQTD7uV9PzDPpJWDNQKAXqJVjo5x2wAHTCER+jakEQYiKAgjRyXvTEZTiNnB/
	 FZ6J2o1+8N3OTFkCe0LaKDsLs+R6H38zHT6uV68FjUYGCopLahXlQlQf57XZnKfi0Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B0F606A31A
	for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 01:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4b37620eb73so4739116b6e.1
        for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 17:35:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335309; x=1798940109;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rvJTFDB8byDKMYsT37SyPJY8jTAZK9pgiE/kBRUGQX4=;
        b=cYCDZxiEqvPReVFnrB28Z/nXZgw6Si0pKmYx9LX+lagtk6dvwxvX2Mdb2WmYfVcs87
         a8mEimJoshffxYUGcuhpIVBArU1XTYT+z52UqwtTLCIoAKr1uJHnSdciMkH3X52ZQ0Er
         ns6YyvYncR1yuRvdli75XVI4nrsK0PYYzBfT19NxzYGIgtmwwjD7mP6j5AM1U+PU01n9
         Ijag2NvlQg7SgYP+EGLY5UQFGm3PNoM2OLQHV7DI+YqeC7NM9ARDqh1KD+YJLM70CMpp
         2LuJp1tuGTJ5AH4UvmBwGA0V+HWDEityqhrSg0QZDz0wCBBnhb1F2UoxrZScx9UwFZTm
         kEXQ==
X-Gm-Message-State: AB4q+uEIGmllPhAST6pDtsZSkFlp427RxJJGZX3X13jb5ZWcMmkymX6i
	baSWVvmFx+XHmHeSyi3BP5tNCCagDOuWAzeN5FSGTKjMI82KGF/cAO64Fwtd/evUCbk9S69or01
	XxsXYka9iGyMSKbFek/Oy7JF67QSicky97H8rKHLgRJiscJGY88FuJAoqTAw=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6401:b0:4d6:9113:25ad with SMTP id
 5614622812f47-589a376b90bmr12903226b6e.48.1798335309749; Sat, 26 Dec 2026
 17:35:09 -0800 (PST)
Date: Sat, 26 Dec 2026 17:35:09 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b306b4d.c835f8c0.2fdb71.001e.GAE@google.com>
Subject: [moderation/CI] Re: tracing: reject cross-instance named histograms
 with variables
From: syzbot ci <syzbot+ci19a9d2518e68e256@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] tracing: reject cross-instance named histograms with variables
https://lore.kernel.org/all/20261219083021.772558-1-l1za0.sec@gmail.com
* [PATCH] tracing: reject cross-instance named histograms with variables

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/68658dfd-e090-4042-9799-11fc6ff3d99a

***

kernel build error

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      9e74372f2d5d53703018ea93805f0f3315399193
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/c9fd7450-c276-4e46-8299-dc8066f69284/config

kernel/trace/trace_events_hist.c:6568:38: error: use of undeclared identifier 'tr'
kernel/trace/trace_events_hist.c:6570:5: error: use of undeclared identifier 'ret'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[l1za0.sec@gmail.com l1zao@zju.edu.cn linux-kernel@vger.kernel.org linux-trace-kernel@vger.kernel.org mathieu.desnoyers@efficios.com mhiramat@kernel.org rostedt@goodmis.org sh_def@163.com stable@vger.kernel.org]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

