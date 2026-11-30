Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006631;
	b=xSQnNVzCPjmObDaUDnRQPFREEEe0bJC/ldJ3V7cmn3cHm4UyaeOfHwX0IK4WW8bcnGWT
	 SAN+NoT8lKwRvMa3eqU2dWyUksZfu+sVUXqr23/fGLfVlTkPj7x65RCGSZ5oGhhc+hOHO
	 jw05mV5QXfxSFggE0DbeFvOANrJkcIO5mo6kw7722z2t4fi+zunRXJyLuUO+JVRMi7vH4
	 gXk7NUp9DL7dBZPId820EozmNVxMzbd7CygwSPoJ13ZPNZLIrVDrrM4e5mTw5Ob7sCNDC
	 JPrEIBauq5YEzhCa8MXCLDXxhKSdjZHdrhOJQ/pXSUfTx1QA7xK7f9D/qNLWoV7DL0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006631;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3eejxSvcpeog4t0/YI6Raex23lkrIwFy+Z0KObMyquI=;
	b=QxAi+YQVESjR6ohitp5ITqQEUbnLUecRDk4XmXSPA3a7Vltq9csyZKBCeztRCbBdAsBO
	 jgtdFAwRfcBlVtFpQwB4yx5tvx5HkoTxTVXpHEyssUWhN9YC4DQGZI/lkJGtE0VahUNnh
	 B/Y6tF8TELW8Ui48c0biTHAnJ3zrgStJIyCagUVh+ZK7aip7DR1HIT1259HYOjc0Mbjpo
	 li34FnpT5A3i73oUM4Z+pEXC8Ugb4Txt1azCisnd+1ZTmGRbNSsndou0oih8BzHNA6N+1
	 0/6YNsyKSZIdB1uydZ34ie9P64wj2FfzaciZOqGuZVmME3vh3/jPvB9GYqg8zbTEjZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEE4606A31C
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 02:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEE4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862adf80a1eso10174858a34.2
        for <syzbot@lists.linux.dev>; Sun, 29 Nov 2026 18:43:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006630; x=1796611430;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3eejxSvcpeog4t0/YI6Raex23lkrIwFy+Z0KObMyquI=;
        b=lnSho5zDDB9/DTsczXD0ug1wlcipBh3ET+WRCqPjmaUwo07ogm/uLzHw6DKx07UL6L
         phydyKfavrUt/VUqZGBb5oQABO8O/S6kCGfyraMCglkImPqqhuI2+oLBeNj2a+kQz0iI
         CNdd5UaxCsQUDit8eVD63p7joZ684rpXsy7/DC3+vx/YVU58IKup5NqNRutvU9sAI47L
         c2ySE9Mm92LycywNwNCwLdjQLugT4hUTpG7gIfA4yEFn4rIltey/yx9Q31MW5W7WI+6C
         RawBhpFqdqFerWFL3/sRxZT2dwCPcwQ3BRLDkDKvq/lUULhHPW9+HE/PlsS7gpqcKIHQ
         sDrg==
X-Gm-Message-State: APuU4Z98B9A1kBHWPbfKLv0tBEUGDIHKH6DHh0vNnETzR6BCEu0vvOiz
	xpZ6udzYQofjjxOjOclQeSg5hLNHpNs0qBBggzc2Jg9twDW2M7xjRJHGAqcU01rYRv/amFf4A8i
	uTrxMt8psR2JTlDCcMDNiq3vPbixAkO/eYdCXRa4Vh0WqZ7cAqObOG2t0YhU=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f23:b0:4f4:4eef:52cc with SMTP id
 5614622812f47-57a09c0ea6dmr30711576b6e.43.1796006630103; Sun, 29 Nov 2026
 18:43:50 -0800 (PST)
Date: Sun, 29 Nov 2026 18:43:50 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0ce2e6.8e3793c5.1bab8b.134a.GAE@google.com>
Subject: [moderation/CI] Re: ecryptfs: refuse pseudo filesystems as a source
From: syzbot ci <syzbot+cicd2cd44b522ae298@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] ecryptfs: refuse pseudo filesystems as a source
https://lore.kernel.org/all/20261124195315.105369-1-alex@amutable.com
* [PATCH] ecryptfs: refuse pseudo filesystems as a source

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/4f6be2d3-b4aa-4785-92df-10b06403bcb4

***

kernel build error

tree:      vfs
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/vfs/vfs.git
base:      ac76500d69684e7096ff1ccba74543a67ed9e1dc
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/4268f792-2ff4-4b04-a950-b66b40924175/config

fs/ecryptfs/main.c:503:50: error: use of undeclared identifier 'SB_I_PSEUDO'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[alex@amutable.com blum@kernel.org brauner@kernel.org code@tyhicks.com ecryptfs@vger.kernel.org frankhsiao@qnap.com linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

