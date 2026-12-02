Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215298;
	b=tvM24EQXLvk5JJVC8chN+1jhJSJa+V4WjEIocYTaokl7GHbbaUNVlwy9DmhGpuFDOhnq
	 T6QJzdYADwU6BPD9ibY6fGIbmXkdajuNBHZK1FV2EqS8suzVaP9Hzvw46NRqDti7VbYe7
	 0Wb8oOTyK5V7Rrq3nAwmLSxYrsnMUfOwtR9leqUA+wm1hBNvKSnElY7rzJHrgitFlSZhB
	 joeTKm6AiBst8q12ZWK100OuFfoIl0+83I+5BRmtfDPoNToMIuuTK10SVLDboGHEpKY0D
	 Ppwp22/MU1Aainbk6wCHMWTIjWwUPk+xJhOoA6V4LWGAOlU9n1CRVJrdrcCHvQFcQmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215298;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=q9ngZifoW8LFBGAiUcFq/qQ7Vu5TUyYF4ERmN0r0290=;
	b=UgTrEic9VthS4VfhwT7B2meSU6U0K2q5WB47MyrEItUof4xd2qgykbyXYss2pl5cMCQO
	 5eYa+uOYi1NDDT1WMmjW+cgARB9sfHm4IEe6MnlLorDvntpp2GRP2kt16E5j8YBR5d0U2
	 V8tFRwgTLAcsm11M2aoW6OrYhbXlS88cMgV3UphGShzJhR3xd8cQK929kXqnhak8brL9j
	 KyB/xOpGJXqoPTK2beAb/bLuDh6+8S9exp5J5kInbbnvrgohyVqzH6tq8388UqgdojGDo
	 W2iBou+/WF1+EBNonbyxRLBl5U9Y2f8QlTIObxC5Ycn2hwBGpIfIfLENPQSIpWi9Ovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83153606A31A
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 12:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83153606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86320da67fdso14817712a34.1
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 04:41:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215297; x=1796820097;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q9ngZifoW8LFBGAiUcFq/qQ7Vu5TUyYF4ERmN0r0290=;
        b=hkAscPqPcvnk62hCInfNX+v777AyeqTOaE0Kdt2sAviKwnv9xO07gv/TUZxRsBHMEK
         azl087GUllXO75Vws57FI5i9Fg4JLUK3LaBJ60L7qKNsR+FyxBN1RqueQrsuzh/8jx16
         UBjDw/qdzUP7p6aF27zXOwQCJfHw/7pVeIjeGEgJkGs5G361ZZCRS8qvweiu8qxcxXgf
         w7/w0+DZEdbJWlVKlNtNfuu7ngm7a4riGYmwoPgdkj6H3dnyG69kByCIxhYNCLHJhOB6
         WBl461l8HaEJG22aRKNE3U2zudEYL/Yt4Pdt5ufsNpifS0mOyyk1w/ll/BbY5nf8AxSk
         qcWQ==
X-Gm-Message-State: APuU4Z82Zkc3z7d3iM5NrhnMPkh/1pXb8BlEnbu4hsv2d2xooLvazpqk
	OPwkrUmHRiLv/hmF1hgN87lsObLX0L8hRRKNzGjKVZFyIYOo0yoI5zUZ3HSMe/pwWWtZROdhOch
	l4PIiI/6WgFp0oByuGnDaCguDQ9rDPQVp19j00CmKv0yr4AoS+KT9YItDhKA=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5147:b0:539:ad19:d0af with SMTP id
 5614622812f47-57a09c11044mr41890975b6e.11.1796215297614; Wed, 02 Dec 2026
 04:41:37 -0800 (PST)
Date: Wed, 02 Dec 2026 04:41:37 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b101201.3ba11d86.1c9c77.0034.GAE@google.com>
Subject: [moderation/CI] Re: ext4: protect quota acquisition against
 filesystem freezing
From: syzbot ci <syzbot+cib317b1cb0cb2142f@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v3] ext4: protect quota acquisition against filesystem freezing
https://lore.kernel.org/all/20261126123611.2517017-1-yebin@huaweicloud.com
* [PATCH v3 1/2] quota: Forbid Q_XGETQUOTA and Q_XGETNEXTQUOTA for frozen filesystem
* [PATCH v3 2/2] ext4: protect ext4_acquire_dquot against freezing

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/85328c83-8ffd-4b2b-9c9e-a6c06ed3376c

***

kernel build error

tree:      vfs
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/vfs/vfs.git
base:      84fb6f8a1ba91eee3ffe6aa519686fce851a0e42
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/849afac6-710d-44f5-8d8e-f11d541aece3/config

fs/ext4/super.c:7214:6: error: use of undeclared identifier 'freeze_protected'; did you mean 'freeze_processes'?
fs/ext4/super.c:7215:19: error: use of undeclared identifier 'dquot'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[adilger.kernel@dilger.ca jack@suse.cz linux-ext4@vger.kernel.org linux-fsdevel@vger.kernel.org tytso@mit.edu yebin@huaweicloud.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

