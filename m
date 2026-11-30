Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010835;
	b=RiIVYbX1sEvupvGub+Rg+rHCfsiDSkoUYvCZGE/m1kV6XjjR+4kuDQTU91ZzNWm6SRSb
	 hZxRW1oWiqU4eZLmH0K/bZyCz+VcIpoke2wjW0TzH7ENcvkbxFRNtUPlw1jd45+/l3Oxz
	 vOwFo4qXZtNPgOkGoV1rOlUjKtB/CS0/qSekmn2QdwDVqLaVdMMRCHNUkvIH/PnrD6jBf
	 4SCEFl4XNxMb51IagVcdcBcXNipvvU6UgCtTY45I4kyHUgeT0yjBwmFcCeS55JZNlaheP
	 vqcoR6/b93eZKjWd6SZdsx/0oVetCY573yAvwTT8e7n6hMI7R3f6hPmQbu+22yIsj8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010835;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c+axcEiwjqtvtOt4SqoMGLEMg2DUxAsfxRoZASf5KUs=;
	b=FSifuP5eAs39YoeBafno5/B5wck655S8OYfMmjf8UjgKhCJsEt2+s3zgan8VdNRgpUDf
	 RmClRudRzxDaqULgVUc8vjRMm4w/V9ute37vlN+0GBGPymCyBQWXdYEZVrjSFUMa2x0To
	 09VJS60IAnsJwSK1nNFQebSRvg+rvjz2O/UaQz9q45V27ZGoa0G+x4VgBF5giRn3b0BdI
	 CygOQxvX6VYh5M5fx9gLvy2DzrXMOK/eQ+8+ZI2/lSsU/vLhEW+WQlLMdfd4ll/mZcn35
	 sdn0sonS473tZBEX2L6cTJLLPrqXSQpriT+B5DcuVsd+YZW9lsYnUd1sSdFwTf/SjZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3246606A325
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 03:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3246606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4fb73e868aaso10885118b6e.0
        for <syzbot@lists.linux.dev>; Sun, 29 Nov 2026 19:53:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010834; x=1796615634;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+axcEiwjqtvtOt4SqoMGLEMg2DUxAsfxRoZASf5KUs=;
        b=T8McKUkJFf7zjjiSyzqxUN+ZFqGK2UQ8a1g59QeHidhB0FpWZh3FkgaGXlXDv/sBVJ
         L+HwXN3uDqxh3MxAl2caFTUOlJq0NYjLA4qEhw19N0/gCm6aBqtPTGkzOJCTlzGXlf+/
         ZRMaAmbfMUuDuXf3Np58O6ObNLpkre2n9kVC1BSoO0QbUWPOGoo1+zjpxeprjHvw+lx+
         EK6ss5f6/YCR1RF36hKTFg7XwYSn45LIlWoGDomfWY7QWQ3p5+u6BELNpLq/lyXlKust
         /upZoI1BlTvBlnsSHcTzRgPdQrwh4OYyvHbmGFa8HPTFBs75zQkwiqR60xkV/y1SgKnD
         6SLw==
X-Gm-Message-State: APuU4Z/RMt8M6dGfwuvls6VQejLDEhuosw4AOzzGMOspxZZLvHIJ+IBa
	UgX0d53wKt8dZMx/vctm7DnOnxbRwgwhwXOaTiOED/uATWSG/JQlLHKf8PLG+p3A8/6ZqIOFE/8
	1yF6RMsrikmEPvSmdbPnWqBn8raoiTuIF0cifDCSzk+ScwMhsrSOtWciQMT8=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f4b:b0:576:4595:983a with SMTP id
 5614622812f47-57a09f0ffe1mr36482606b6e.28.1796010834016; Sun, 29 Nov 2026
 19:53:54 -0800 (PST)
Date: Sun, 29 Nov 2026 19:53:54 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0cf352.8ccee5ca.1045fd.02bd.GAE@google.com>
Subject: [moderation/CI] Re: exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
From: syzbot ci <syzbot+ci2e00d63303169333@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v6] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
https://lore.kernel.org/all/20261124212236.830224-1-shaopei_1012@163.com
* [PATCH v6] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/3e4265ef-6f23-4a50-be9a-07a06516a276

***

kernel build error

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      36edb65f309977762fc001c17dcab748bad4b7c1
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/ec53cb69-b4cf-423c-81b1-72bf7db5c8d4/config

fs/exfat/file.c:832:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1153:14: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1318:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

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

