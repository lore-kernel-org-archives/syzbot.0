Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427987;
	b=pHtEzJNJZm20oR/6mDaC344WCX9pPA6KPe48KGFwjHn2J6rzDL7h3gkqgDFza1gjvfts
	 jzvGVgJnBgAzs1mfSGafn3JMQhIhZi/CvOxzcTpbvpFvUPB/wYsVzoMu7SxKAz5C5CJUK
	 lO2QyMNodZvrKHqbHt2CaaITHDzipLlhnuuOC9oIXXaE+bFmieJzOkGbZ+E5sAGqE4cRO
	 iuf3fTo0Nd+TplOK83as4eP2x/gMQ4T6O1Swsj+FRpIbmpt+6YRHgDqTnLwtib5oCVenB
	 zmt1XUS3tsJTNZ5OkSIFmKXBSvjCo/OL+3N1mIMByH0RKDdlDE/U6e18pdigcrc+/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427987;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PLC7NFHqefR0pSo7t3ciebPghJBeMzhAG35LoW0Sa5I=;
	b=ti3Rk1TZJLi0b8cd6BY2iD9MdDo4/TjkFLymkoznHBsRZHDNeLG8JHIJ09MD+AHSd55w
	 ufml/EVAFjvxgTLe4r8plc9YqKP2gymv4ZVTPEH6RPUIScTxMBXfWn33VAbB8IcOdPDGe
	 L821GvMnZ/AzpnM22bg8bmnOW/hRGuFsiRPDM9J7fcF5jRwYyE0zkGDDYNoHX4zLTpebP
	 sB1JnhE3aPOsVeS4xY3yFzJFMoNd+WQcwo7DKL6mWqvbhdJfgqidwzDsXBzTrc8rWJNKB
	 YNzj4pClKRDVxIaic25L11QfJvbGoaUyJMeClJ66eBzI2PqaHUWWJxxoraxVdIgF7VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3D1606A683
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 03:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3D1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cc89e86e9eso6110752b6e.3
        for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 19:19:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427986; x=1799032786;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PLC7NFHqefR0pSo7t3ciebPghJBeMzhAG35LoW0Sa5I=;
        b=1N4UhoU/2gmZAqWt9odtgShxHQjNkwqvPrh5vmf73oVQUDoUEFt5db4gMoZsJ0HKSm
         OShic4aaCQcw9mcWx5BlkMD3BVY7oZTE3WyAE6ikZ1qhuTx4ks0Lbdo7+Tn+/Tq9ukqf
         QUZ4njHAs5Mp6agelAMu1gsuTj5hQ6jREmjVweyc6tbJsgCCBMQpclbM+pG24t79n1+c
         iEDDeWP4dEMkZ6rzEWnVNxftL7ojtbfbcafmvvQMP9Xwd/6OFJ2dsApeuHyIrleN9WLO
         VsyEkoJfEx/GUfUe/d87xMc2pgpEStFWGn0/mMK2qYu2aXi0ICqSKn9Oi+bAkPJeFtjf
         cuGQ==
X-Forwarded-Encrypted: i=1; AL+hErFXaTJ5T2bl6wpSI5vk2JFR5Id6bT8ROVbWfczmOqO7fI9PLI/0YYJHfglJOI6STIpvIXbGUMk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEPC7BEEC4rMb+00XpIRjKC51Nb9V6vVKKehW6IofQoisJiQ/M5
	PmBApu0hlNETAqvX3BzG1bcwqMKlU3pB5nWiXAyc1du0FZ1ZZq+4uomnCke/4OcDu4nwjMMruQH
	TxMJXWAX1XmAmch+psixV97QheuUQ0M288XqMHxWK2d2SSL4gIcjHOS62D2k=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c211:b0:594:17d:e9b3 with SMTP id
 5614622812f47-594017e254emr1421460b6e.5.1798427986160; Sun, 27 Dec 2026
 19:19:46 -0800 (PST)
Date: Sun, 27 Dec 2026 19:19:46 -0800
In-Reply-To: <6ae6846c.64e51036.15cf6a.0003.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b31d552.00b9346b.be1cf.075b.GAE@google.com>
Subject: Re: [syzbot] [block?] WARNING: lock held when returning to user space
 in elevator_change
From: syzbot <syzbot+48ca80a8587c1d97c433@syzkaller.appspotmail.com>
To: axboe@kernel.dk, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ming.lei@redhat.com, ngocthang2710.1999@gmail.com, syzbot@kernel.org, 
	syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    742bc5bf1c12 Add linux-next specific files for 20261221
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1553f8ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=f90d88f0a3d2d65f
dashboard link: https://syzkaller.appspot.com/bug?extid=48ca80a8587c1d97c433
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=14006511580000

The issue was bisected by AI to:

commit f6661b1d0525f3764596a1b65eeed9e75aecafa7
Author: Ming Lei <ming.lei@redhat.com>
Date:   Wed Nov 27 13:51:30 2024 +0000

    block: track queue dying state automatically for modeling queue freeze lockdep

reasoning:      https://syzkaller.appspot.com/ai_job?id=149e85a0-27a8-468a-949d-775da8764890

AI-generated root cause summary:
A race condition exists between concurrent DM_TABLE_LOAD and DM_DEV_REMOVE
operations on a device-mapper mapped device. In __dm_destroy(),
blk_mark_disk_dead() is invoked to mark the queue dying and start queue draining
before waiting for mapped_device holders to drain, allowing
blk_freeze_set_owner() to overwrite q->mq_freeze_queue_dying on the request
queue after another thread in table_load() freezes the queue via
elevator_change(). Consequently, blk_unfreeze_release_lock() observes
q->mq_freeze_queue_dying as true and skips releasing the lockdep map for
&q->q_usage_counter, triggering a lockdep warning upon returning to userspace.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=48ca80a8587c1d97c433

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+48ca80a8587c1d97c433@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: f6661b1d0525 ("block: track queue dying state automatically for modeling queue freeze lockdep")

device-mapper: ioctl: device has been removed from the dev hash table.
================================================
WARNING: lock held when returning to user space!
syzkaller #0 Not tainted
------------------------------------------------
syz-executor396/6252 is leaving the kernel with locks still held!
locks held by syz-executor396/6252: 1, on CPU#0:
 #0: ffff88802afa5468 (&q->q_usage_counter(queue)#56){+.+.}-{0:0}, at: blk_mq_freeze_queue include/linux/blk-mq.h:960 [inline]
 #0: ffff88802afa5468 (&q->q_usage_counter(queue)#56){+.+.}-{0:0}, at: elevator_change+0x33b/0x5e0 block/elevator.c:684
