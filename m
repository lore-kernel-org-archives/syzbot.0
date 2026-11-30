Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018821;
	b=LdncaMsbDkJp22aKbjirbvo7ka+waey7fLCOivUeB7Wubbrzr+s4Fo+D2bCLfrSBIKd1
	 Cx2j9GWCwvL8+BhaZCzPiRyMKKGwkyL9mRE8UxSvfgF5L3ucFNYviZ+E0q24kMRDYw4iV
	 wgvG//8xtjsWF6O6lvXWYH2SuCuXU3EnPYUIGEB80190CJZCAmBiMCkXfXNAgSskeyidR
	 BCWVKZLMRDShXX6Ukg7eufZLjo+scry2IuaEuQrBP3EpYVc+p0QLEfhcQ84lADG1ntQ96
	 YlQau4F6zNoyz5erox688l7zpWnA9xvKy/QoKLY/W7Q/nEeb7bEg2Vv2lrEERMio2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018821;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SVupOde8Xwx9/W0uW3SkDCTdRsXay417wKNYrKgPa1Y=;
	b=MMHFS0r+Tm5JIv5/o4iF4Q0WRqiTxTCdkssYd3zCpF89+h5wstiVmvmrEJ6MLt26Tqjc
	 eZS0YbIksoVQRE+3h1T0oRrZkmg3X1BphBR9c7XmbFEXnOVsrfIAdhIQ0qFSrpQ994Fxa
	 vf6ZqCbdRuBfn3nZAyCR8bCYuapX7jUehtv/xQQ/M1vEvYNmY515e7ORedo0wI3r90MFu
	 meaOKxbEV+CXhIXeJKXnt+GF1uKl+g5E54VWQ1OMsdBeASNOys4hjeJXm/lq2EZrDijw0
	 IJYQ5n3juDrEy+tKH/QCB3t6PlyMwJD2STou9TdAxaRp1gG9kNjVtnr9a5LygUAjjiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1F2606A31C
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 06:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1F2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57289376805so8920346b6e.1
        for <syzbot@lists.linux.dev>; Sun, 29 Nov 2026 22:07:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018820; x=1796623620;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVupOde8Xwx9/W0uW3SkDCTdRsXay417wKNYrKgPa1Y=;
        b=eW1+WjgDk4ftatxgYVkCqY6PLdc86ce0aZBeGSwC9NvNorF1k7bmdvTO82Lx/N7+kt
         eqrIh5ChdFCaw+b4AL99ZGITRFq7kyvByhPfc+6MMFW44gvIzHChZqmfR+ygCs3JGsd4
         M7oAmCIfA7vRlYzyI2OodtEkR7rVsjEtUzISAgyinudxJkORVXQUk77FiiF4VACBu3px
         Oz/G7fjRuBChQv2w218KTE2/c8qJwusz5tD18wjiemmysGSmOzJWAT5WWL1/QMo9GxkC
         MgdqHnvOloXgA7IavhzAjqxoTJwgOXPjKiV/53/oK3e8o2CdXYzwvvyy4L2OTgRCXBkI
         Ywig==
X-Gm-Message-State: APuU4Z9XgDjlPL0J/mRxCChZcNzqR1yAS9AKx8NoumqZAOcsLHXBjUML
	txqGTOjNNQ1h2wuwQ2n2Go0wrgUplN69pFimUX8oLbDVNJt1TKBZm4r30BMqARnPo5qGjDSkUhv
	a30zwC+UQvR8vnPjOD9LXtLn8B0ZQcX2mP0U2qACa41gv7p3GnbfeWMxUAog=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6711:b0:4f5:4eb5:1cd3 with SMTP id
 5614622812f47-57a0cdde540mr33018635b6e.61.1796018820298; Sun, 29 Nov 2026
 22:07:00 -0800 (PST)
Date: Sun, 29 Nov 2026 22:07:00 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0d1284.c4dd33ab.25911d.002c.GAE@google.com>
Subject: [moderation/CI] Re: exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
From: syzbot ci <syzbot+cieabb72aebcbdf0ea@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v7] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
https://lore.kernel.org/all/20261124230746.850528-1-shaopei_1012@163.com
* [PATCH v7] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/80729b43-074d-43d4-b97e-36a900a3320c

***

kernel build error

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      36edb65f309977762fc001c17dcab748bad4b7c1
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/a86292e7-a481-4a6a-8904-53e2558bbbaa/config

fs/exfat/file.c:841:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1162:14: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1330:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[exfat@lists.linux.dev linkinjeon@kernel.org linux-api@vger.kernel.org linux-doc@vger.kernel.org linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org shaopei_1012@163.com sj1557.seo@samsung.com willy@infradead.org yuezhang.mo@sony.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

