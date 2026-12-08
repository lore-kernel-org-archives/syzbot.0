Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744428;
	b=fsuZWAoIJIQ+9SgWs9HPdoewxsHqX826y/ZfETstcaaFP/oWAml9CHuLFJMRcF7l1oLW
	 wrXmnDB+lB9DFIieluJ+QrIbwhU4LSfojCkFfZSiu1Ujgr7TU5VRm/IniM49mcf3gfGUV
	 J3ljMirIOB8OrYgu8vshBGOGX5SDjHgECJfak7/XiCkTYQRpjRtgfbEXPd0WRrEckYfTe
	 0ebzWCFVBPCSceWx2+nVhsAnPKCCS+QgBsrhmIkbzgmCz+CjK+VoNvUpz+Y4eGOIfE72S
	 2Fkb1BapRS6k77U43kC+7M7U5Dkvk3XvOFDxPEfPoGLlfwDACtxJw8nyp4HBVH6iq5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744428;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ChDFbvgVcEW9B77XdxjhMf6yqo74imxz+j+zzJrR9Dg=;
	b=B2WILM0PVa8SoAJqC/kXkW0cRlYh5rSWvD8zIVw3UbJoeQW2E6UtnqxOuiCNojGO51e3
	 PQF0b2r7qOlZ2BhKZiNL+GJcRDgFgr1iiwyLtDMfuwlpjNlt348oqFTxHzXtjwV68HDti
	 +d+gZK41cVQ351ybfm1T6Ld20W9Y/MTrBuUyxg+kuddijkViTXbnx8N7lGGOdWDoh7kUc
	 R1dfWjfqNuQzD0ax4q1+V0mdIXBoG1IuIIgKQPfU69vqW6vouMXwP7pKNjGd9hgmfwikY
	 seC8t9rP3UfwAe24d8+AK4J2j30BxRe9gmDIR+RlWc2t2/1AD6Cb/J7Pf4Bv0aeKNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7889606A32D
	for <syzbot@lists.linux.dev>; Tue,  8 Dec 2026 15:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7889606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4fb73e868aaso5362278b6e.0
        for <syzbot@lists.linux.dev>; Tue, 08 Dec 2026 07:40:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744426; x=1797349226;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ChDFbvgVcEW9B77XdxjhMf6yqo74imxz+j+zzJrR9Dg=;
        b=0kizY07dCkJGYTSCI0dRVkAQqfeutGdp2zvM3VfFb625hqYfDHImn3OpPHRZzjFYvz
         8UiZZ/MltijtjcU71/Gf8u9sza3sIeB7Xx4ECm2CFREsQ9RTOu7OdNBpvaKGyS0bgis9
         4gV/msR8Gn5wPO1FSjIkKvys5UCZc2+1ifjETuoCX+GS61vAXmDBhaMSjvtEIP7WCHOx
         HrQL6V7+REIZQvA3lnnaNxUIw2saAaiPnZjkdqrdoqNPaJgo9aQIQQMhQ5m4csAdTEty
         AIEB4R8RSgRjOPEDWYhKZSK2aVNpDvMFzaOmLtS2R15CK/ayn+S4iCszURK4nQyKpUA1
         LFVw==
X-Gm-Message-State: APuU4Z+ggSIhgBTB/5BmcA+QohzmM10S/LHZcNvt6RELtY8DQyu1/iYG
	Rj2GIaii7W5IQM+BmIWidvMSJt1jUN74+rXKTsiP/ydoMefmnAa0VbLxQnjXoZdBloM2fZeYKP+
	HCvUxX4xyRpcapuv3d3p2l97rzhfyao4CWnDmV3pC+2YEJBSN1YY3EqiKAqo=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3193:b0:4df:5cd0:89c1 with SMTP id
 5614622812f47-57f20752047mr13805604b6e.23.1796744426720; Tue, 08 Dec 2026
 07:40:26 -0800 (PST)
Date: Tue, 08 Dec 2026 07:40:26 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1824ea.c75655e7.1eba5d.0110.GAE@google.com>
Subject: [moderation/CI] Re: mm: use softleaf_migration_mkreadable() in change_protection()
From: syzbot ci <syzbot+cia870eee5a1cde9cf@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v1] mm: use softleaf_migration_mkreadable() in change_protection()
https://lore.kernel.org/all/1b920241d08ed3c39c2cd19a5507529bb3af95a2.179618=
7429.git.chris@chrisdown.name
* [PATCH] mm: use softleaf_migration_mkreadable() in change_protection()

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/ababeaf3-0e14-44c0-92be-c8a3425dd740

***

kernel build error

tree:      torvalds
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvald=
s/linux
base:      36727e33dc6a7655d52370afb22696a0b418d70c
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/497d2cfa-00d9-4032-b160-8d47dfe14d3=
8/config

mm/mprotect.c:228:11: error: call to undeclared function 'softleaf_migratio=
n_mkreadable'; ISO C99 and later do not support implicit function declarati=
ons [-Wimplicit-function-declaration]
mm/mprotect.c:228:9: error: assigning to 'softleaf_t' (aka 'swp_entry_t') f=
rom incompatible type 'int'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[akpm@linux-foundation.org baohua@kernel.org baolin.wang@linux.alibaba.com =
chris@chrisdown.name david@kernel.org dev.jain@arm.com jannh@google.com kas=
@kernel.org lance.yang@linux.dev liam@infradead.org linux-kernel@vger.kerne=
l.org linux-mm@kvack.org ljs@kernel.org muchun.song@linux.dev nico.pache@li=
nux.dev osalvador@suse.de pfalcato@suse.de ryan.roberts@arm.com shakeel.but=
t@linux.dev surenb@google.com tz2294@columbia.edu usama.arif@linux.dev vbab=
ka@kernel.org ziy@nvidia.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

