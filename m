Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427372;
	b=bkK1WHTkfsKyTwUNDelqtBSI7TT6d7G4acbtMOi4ad0ByDvRMD/HiZJkld7Kq2xvR8j7
	 cG1PMmJUIoUIIiE7EYRttVEu1q4GEQouszwTC++1KfxnRfIrCUqQfb4I3rNqdB64tZaq6
	 0EHYE+mDOlTuGfMJPlxvIeMfDLVrbEpnQyDIhQ6dfPS/nWqHQQ8MJcTbvNMdYkBJZ3GyB
	 mfO4paQaR7a+bp/8HygrxpxWOVdvB/N+I6pqYDumzQIAicE0koOD3tBx8jNjURLVhoTpR
	 eyc10IGYY5SSECfq0fRGjbNvWbR+YKBBHwfRMK5s01k/+c85/KbWJYFDqhOXUNe0ytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427372;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1w/spDzIBfwXNy2fQGecpiIvf/YU7R+6oPRCvIqbLMA=;
	b=4bQNOpS22vwJ5zo61XQFB8sQ7fnIP9vAPLvhTnkpkfPHqCNn9k4KaM0eJQHYugGwLFru
	 qgMtAhNwiri1gcNV8f/LBr0GFeCmXu8tTQbKvVyDrjx+vLM73AzMj1sOwNK0lxLTvs9G1
	 Q1PcLOI9OPqgHUBg7LBDjG+gzD1oakBV/TshbZvyK9Hxktux2FkqNfO8nQJAhuGz1SYL4
	 YpnbxDTMNXwykLw29wjtNT/DO4bVbsKtOPyI5lTyPU4Q5a/Kv9zDU/kzfBt2C6urzooe6
	 SvyWcADtiDjG1/Dwi1Ldvj8pe5C1qWF8glmWkC7i9WRzD0BL40i9wTo9Cn5sg8UZNog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5646606A322
	for <syzbot@lists.linux.dev>; Fri,  4 Dec 2026 23:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5646606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-863fb940193so1394112a34.0
        for <syzbot@lists.linux.dev>; Fri, 04 Dec 2026 15:36:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427370; x=1797032170;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1w/spDzIBfwXNy2fQGecpiIvf/YU7R+6oPRCvIqbLMA=;
        b=xxNnE5WWHQIlklNccM+qcgEXFlepgncIJtf3cwauVJV0D7dQa/9LZ5JwFFxgCU+uO8
         6baumG+yiBCV6QOwruTDE8MuU5T9h3hp6TrFUZykzF5TF1ha962oqXCJF3b9MipHW21a
         ONlMkbUkzu5DWOv0ysbPU9GlR8r+X7fx9iRglJf2kg81nOF4uLh184L2CC4yz6k51DFG
         2fdee6dgT88H75//uwZrR9WMIaoGAcVhcls8ZaT7YqN8J/ooC4c5cHAnaz+xSRlRJeMg
         Rd5taGM+JPzqsB05d49QuE7O9gAD3ZdbybsuERD1dgfScY0pcmhT5Thsr8BYWF973cAZ
         p0XA==
X-Gm-Message-State: APuU4Z/1pxrCUB4j23YZa8T7mp/cxf9hiVIhaCfzB3FegoJFsipd4YMm
	KcCIPfV4+4wdD4dpsOif4XIHuM6Jmo+KQPFnURVAqpc2e8URY0bVcDL+/x2yhqD1Ao0YmK1xbFB
	/z8v2BhQTDmkVmRM0WdlHGN8VR9OVprV04KVrUOdH/AMISQLHNx1UVsMPfAE=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1c84:b0:71b:3f6d:6144 with SMTP id
 006d021491bc7-71bf2085802mr3334497eaf.32.1796427370639; Fri, 04 Dec 2026
 15:36:10 -0800 (PST)
Date: Fri, 04 Dec 2026 15:36:10 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b134e6a.8e7d6985.3a952.0018.GAE@google.com>
Subject: [moderation/CI] Re: net/rds: defer CM id destruction to a workqueue
From: syzbot ci <syzbot+ci4a57bdb073eda8a4@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v4] net/rds: defer CM id destruction to a workqueue
https://lore.kernel.org/all/20261129094231.1368-1-chenaibing@cmss.chinamobi=
le.com
* [PATCH net v4] net/rds: defer CM id destruction to a workqueue

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/1adeea8d-1573-4813-9a68-d3d09869d87c

***

kernel build error

tree:      net
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netdev/=
net.git
base:      e9d78fc6741ac06d438cf64e314c28e57014432a
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/c475b306-6f3a-4383-8e9f-8f8abe2e0da=
f/config

net/rds/ib.c:408:14: error: use of undeclared identifier 'rds_ib_probe_pend=
ing'; did you mean 'rds_destroy_pending'?
net/rds/ib.c:408:13: error: incompatible pointer types passing 'bool (*)(st=
ruct rds_connection *)' (aka '_Bool (*)(struct rds_connection *)') to param=
eter of type 'atomic_t *' [-Wincompatible-pointer-types]

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[achender@kernel.org chenaibing@cmss.chinamobile.com davem@davemloft.net ed=
umazet@kernel.org hdanton@sina.com horms@kernel.org jgg@ziepe.ca kuba@kerne=
l.org leon@kernel.org linux-kernel@vger.kernel.org linux-rdma@vger.kernel.o=
rg netdev@vger.kernel.org pabeni@redhat.com rds-devel@oss.oracle.com stable=
@vger.kernel.org syzbot@syzkaller.appspotmail.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

