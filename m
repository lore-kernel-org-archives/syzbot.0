Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219142;
	b=pQ29mz7RoxoKn2nCAW1hHhzNeW9gWrgqg6jn62GOobdqMc5KM9+SvgpMyG3mrWyuTpNq
	 6N/i92mbmxBIft08VXV9vsx+nLI5rvo+vfnjA32T5HDgYwU2kbBRNQ/SyzEbZlPaW0uiS
	 WpvKghthGbNVJ9ZchkTuGctJlLQcVUKaiA6K5DJ61fQsLWkhPuhbNKaNLkcspoeNQR7B9
	 neY9VUmyGrSUWO+406tMuuUbZkMV8a/3I2gp8T5PfgLM67r6bV5RM/1wscqUVoESofW9J
	 uPyBJsm2F2msdk3Ju+HoXdC2X4yHgfyY3xj6YkJKv5FfS92rxRt6UKeeImBOAspd5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219142;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QQXLhDv8je6h8WqFYDjuKv5yd+UmYZz7V83cwSVWFm0=;
	b=U7p6uFzkJPgcigqy91HXMwjfAS1PHrDJ9VdydBMIeXpK4ZlsNqtHI9a9lbpo6KctY5r/
	 XQXEOa7NctOtH7uMNBgyeb1DVMdo+fyMri8tINKqK267UfbZwGjNhU+DNG2O0jR7zqUKE
	 9DADNUXSm1DxEeo25dIar3CQy56ghtzzRJKG9yzMUdjgEdrK5O1/HailHn0Ui+fR1CpUo
	 ntrcACqJgqc68JeIe1b5rAAE9jOSvS/ZneVrx2tuHTSgLjUDfHKIaT9XjMBraiIXo9VVw
	 q2Kv3hOYjCtU2AbWF95Sp/ZNA25FICJRTxPfmg+O/rl0td2Jvtef3KsJ5BQImbv2OMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4B1606A31A
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 13:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862c4207de6so13784249a34.0
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 05:45:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219141; x=1796823941;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQXLhDv8je6h8WqFYDjuKv5yd+UmYZz7V83cwSVWFm0=;
        b=aD7UghzyIQEJZy15wNTuOoRUQnYAQyGyrLbXPUBE41tvKww39uQJVdre+2EQ6FLfwT
         HKM5r23Y8a3inACiNEKg3c3kNIEhqkn3MY7xdoFqVnfzFjERsauQ56QuuyMqr8aXg08X
         2zW+bzbmlt+lg/88i+sO6Hnib6XHBhHBJda9uftWMB7hddznOBxnuPT/DF7nD7eOKL8p
         XVoAkPs0+NZLNtMsh8N9K8LAFBtGt+Buq7tQ3wYZ0iuGLvhxwTAVkFsH75fPQVc7DeKb
         Ku+mp06XuBSX2kD88VMEAOeIpecTbfUqRWwx2goiFpaBj46T1F/LB/Ha2pFy68weXvKA
         pzKA==
X-Gm-Message-State: APuU4Z++Rol6xHmDdIXZF3Zw4MBSma6nfjGyG7NPMTIKM9YTGBuNecs7
	8AozfqFU2+YK7qVtD2jG0DL1FYsah7pEX8oEuYtqFHtnCv1+8pIldYYOAKSpQbss1zmxxXw2bMz
	HLDGGJAjyeY5g8xVcFzrcPA4f2VPj3+o+V1gxotsumNp6lSW+5JjB7gb8zYI=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1520:b0:54c:d3dc:b544 with SMTP id
 5614622812f47-57a0b54a526mr41970292b6e.32.1796219141489; Wed, 02 Dec 2026
 05:45:41 -0800 (PST)
Date: Wed, 02 Dec 2026 05:45:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b102105.8e3793c5.1bab8b.136b.GAE@google.com>
Subject: [moderation/CI] Re: exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
From: syzbot ci <syzbot+cib9bbef3ce49fbe74@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v8] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
https://lore.kernel.org/all/20261126125216.927053-1-shaopei_1012@163.com
* [PATCH v8] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/d936be90-26a5-42a9-84b5-7fce42486695

***

kernel build error

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      833f6b288993f9b8f8df7f45dbb001f2e12166ee
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/249ff35b-6526-4edb-a5bc-bd5129df7a62/config

fs/exfat/file.c:837:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1064:14: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1224:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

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

