Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708984;
	b=RXE3HHp3JvRkJgvXBmxf2JYK2dzec/GE1J1giAVuMx1w+WVZmcXnxi4AL8wESw0OtJ20
	 mOJlctgI1mN0fMr6T/7AXq0Q0Sq1g4SwIYbiWWDM+332ESt1z0jy7Q1lE5WX5gNEqJUA4
	 PLYHeDp/4jKYNcutvvp2bZvSnIBAaYTxL2TIDgK+I3Kun+7UdBhZNmBpvjGEQabdcgGXZ
	 J4V4/Csu2HxMV3sw5G0Ra1KL2f8nZO4GCKTJrmKbWMeCgZt3FNDxdLM4aNjdwo6OSqlg2
	 VUH7aXnROKuyKSY7d0vlwfqNN4gNmPjiBv+JldUPqk/z1m2q+VNdSilPJm+y+WEJRcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708984;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SRgFutIDLgK+LsDTMuv7/Kh+QOjkL36v0yQlEwCEnJU=;
	b=yykMuV0v6jfOsy4V01y0Ga8PI4RLNwjJRmFQKJtEgxLLpIdPZBzHZO6+XfnwCQzDUXHe
	 LdFsGDkR2s9jcqrfUwFrVG4haEf6FAe8gqf6nznH3lwdixXzlZ/1JCg6hPp3U5Irc3ncq
	 Cts/EnvsDogoKT8t3s6Cxcht/TZiQ6DEa6xwyWgEukfVFky4IfJCV2KHLJj88z25huwgj
	 bGhw2Wo4b9dPq8c3B1mQypvNi7H4y1sC1DEtO3gpu3fEKkMIKW0OUL26DX95UwAwf+aPq
	 xEzMbJDG7pjM9J1hSpbDW/M6jlmnyjTMn8v469snbpDCOnCYnOr15RLg93ESenROZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0C2606A32F
	for <syzbot@lists.linux.dev>; Sat, 19 Dec 2026 19:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D0C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86621a65739so3600742a34.3
        for <syzbot@lists.linux.dev>; Sat, 19 Dec 2026 11:36:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708982; x=1798313782;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SRgFutIDLgK+LsDTMuv7/Kh+QOjkL36v0yQlEwCEnJU=;
        b=LEIcIQkFnbShKqiPewA0+v/IZOv/VnQZRlr5sdspREMIgFxYbLhQ3nuAGG7maN4Hx6
         uiI4Js13VkqLYcqcFbAlB42WAE2VYnCLpzMMV5oqcLfB9UJWOhppSa2tajKLBWK8N+Vz
         f2PmJO3BVk4zpDTRfKC928lXI7KYAL6cOFC6lz6y0TPHSB7BM/5hUKmxUfWCScsqcwOo
         0uiG0qVkyAezNvP3GVI376WB8nZjNNOb5v9S1+yaGb3pLt9OOi19LGRcodttrjBekWdf
         3jmiqc2QCdnE3VcbYldtQ8up+5qHPtOZNQ5dJhfYKi2SrrPwiOhmhw+wMWu283s01rNx
         fvDw==
X-Gm-Message-State: AB4q+uFgoZ8cyV87ZXF7yKu+KLjwRzFXsx9uQYSkd53GcPEvYu9pZ7zp
	mY9SqTlGH6I3IERgbEPnOS2vOmEldD1X0mH4gJ/Zm8NqqbSuidwAJrKr4u4A1JrnXmrQ159G51Y
	3iXa3QcTqrwEG4Q4adPJCoY6hiOzZpjX3YteBqjAJP3wntDoi/cpMTYZoIp4=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:16a8:b0:4fb:f1d7:932a with SMTP id
 5614622812f47-5853e56fff1mr2209510b6e.3.1797708982565; Sat, 19 Dec 2026
 11:36:22 -0800 (PST)
Date: Sat, 19 Dec 2026 11:36:22 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b26dcb6.38a2ead0.26f67b.0001.GAE@google.com>
Subject: [moderation/CI] Re: io_uring: speculative issue on kernel virtual threads
From: syzbot ci <syzbot+cia905ad3313c75c2a@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] io_uring: speculative issue on kernel virtual threads
https://lore.kernel.org/all/cover.1797005462.git.zhangweichen2026@iscas.ac.cn
* [RFC PATCH 1/3] io_uring: issue speculative IO on kernel virtual threads
* [RFC PATCH 2/3] sched: run io_uring virtual threads on carrier scheduling entities
* [RFC PATCH 3/3] io_uring: help queued lock owners within worker limits

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/0c0ae155-2111-4098-ac8d-97f706e5a22d

***

kernel build error

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      df2908090cda368b01ff43709f51890076c56157
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/f12309d5-8de5-4c2d-8d6e-fc54f720d0e4/config

arch/x86/kernel/process_64.c:709:2: error: invalid operands to binary expression ('struct task_struct *' and 'int')
arch/x86/kernel/process_64.c:709:2: error: invalid operands to binary expression ('struct task_struct *' and 'unsigned int')

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[axboe@kernel.dk io-uring@vger.kernel.org zhangweichen2026@iscas.ac.cn]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

