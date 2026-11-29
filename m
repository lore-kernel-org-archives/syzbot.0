Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982193;
	b=O5evsCcyQpgnpDxyWHbP4/8UQHzv76Yb6n4coyFdZt79RPmcfkw/nWnMj9SU61U3lgY3
	 pdckPwmMs6vP8bcQ4/GlRvK6URYpH+8G5Lxj+5w7dMHh13Mg4c/OGwjOgQ2vlE8TU8OdW
	 NNNgItmSY0LiVBIo33vrsaIBM5VOsF9S2bwCsj+8IqccFJLa3L8mD1HqkCpBgQPkD+6bM
	 aBw7wsxRoPgMKlGUWESQiLYUs2p5WO9GxrX8piEzAj8PA0t0lVp/2MUQ8bnv77FJc9AlJ
	 VxSBM+P5gUbqTg7I+KRsUlZYxa3wbWV7gXWKlqt2As63JGwYdSVZuS6vyVJ+6bXOu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982193;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3L/dxGVrTQ9Kfs97VtmOgxlPK9SNjXcs7+io2oBRBvs=;
	b=lCmL1MZXWa6wXqXMMM2tYiRqrFx8B4jOK+YM4o2XAIfxLK04LM1qdJhKG26Emb9zQXet
	 +wkkRG2ECg2voiRLIq1Eza93MYutvaXcC1QlmRnZtET3hhuspKgdwoK/0KOEbH+eXXVu3
	 AdPXuLGm40PFP9Sthe/gOFPyFtQzTnK20PksvkPdm0Sm0h4B9wqrPGjED3Iqr4T56+XGX
	 THPdmuZpAg5kaWfBI3Zhvq9ftdXiFLDwNZzbBMrgNt/y2Qx+CqGGtiBSwM4vDs3s78yR7
	 Zoao2XvBnoHsCFZfYfGgKdH3aknW/O+9R6Bx/HYczQRzIaYl+ejMeRszX74pa16BvEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23068606A31C
	for <syzbot@lists.linux.dev>; Sun, 29 Nov 2026 19:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23068606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4a68926c8c4so7787799fac.0
        for <syzbot@lists.linux.dev>; Sun, 29 Nov 2026 11:56:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982192; x=1796586992;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3L/dxGVrTQ9Kfs97VtmOgxlPK9SNjXcs7+io2oBRBvs=;
        b=PlY/UNn+kP+plq64h0vruF4mdyEG4GeviVVyET0xFFsOOZZpCk7A+lWpXxlN/BAgv7
         ZrodJgK4YupWo1x/JMrpUTg8QCqL54dqLIaUF+OSqz5oh0bBk5eQgpj3ahxzY2m1DO/t
         z6paO2IMz6PN6KU66I6NXAkba8dbY/+TQaXyPkr9rt4x/+AADRQeX4iwKBGwut1VVDBs
         2rwtzIqActLwm7mwt5PiUNXzj139sSId1r7uNgsFMGIvUlMfAts4Jwr/MWx3S2PW9XiA
         zSTHHdbQFAOXwt6u3+uV5CYELVHlqWBX7I26RXu7siliI/MNpoSPT+MlpVOEbdwr9jv5
         BJlg==
X-Gm-Message-State: APuU4Z8lIR61QJO+BbSG6+jlXlWFjwsrlFUvKUgUjlPS5zx3SIby4yjq
	KwLOXg+On3z64cXEmXzXM4X1Dh1+6Zh0tOlIAefA0UkeG8OqEdSlj4/ObpOLp96AUZthq4JV825
	nnVtyXEuNapplAQqJH8DX8ME+TSzrMlOlN8riujnwrIPk0pZa4EwnUjybtGc=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c2f9:b0:522:1ac7:a573 with SMTP id
 5614622812f47-57a0bc9fcd1mr32496739b6e.43.1795982192105; Sun, 29 Nov 2026
 11:56:32 -0800 (PST)
Date: Sun, 29 Nov 2026 11:56:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0c8370.c4dd33ab.25911d.002a.GAE@google.com>
Subject: [moderation/CI] Re: exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
From: syzbot ci <syzbot+ci0b15fecfed778596@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v4] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
https://lore.kernel.org/all/20261124142807.773299-1-shaopei_1012@163.com
* [PATCH v4] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/b7318410-4dcf-416a-ba87-a330990e422d

***

kernel build error

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      36edb65f309977762fc001c17dcab748bad4b7c1
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/2b487c9c-9b47-4be3-8fe1-469a62cf720e/config

fs/exfat/file.c:827:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1116:14: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1315:30: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[exfat@lists.linux.dev linkinjeon@kernel.org linux-api@vger.kernel.org linux-doc@vger.kernel.org linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org shaopei_1012@163.com sj1557.seo@samsung.com yuezhang.mo@sony.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

