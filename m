Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163727;
	b=N1FVG8eTfZIo57WG+k1PlOqyQkkbjtoAHETz525+vWPDbSk4nqtLVSijlRUfazE77mGv
	 VIJYgMfDoAqI0ZKuCQBY0HW+ixEJfy1HIE1GXlscNTPL2qj+YvJ+FOW8m2tiODMUH2hS1
	 Td3UhlgEpqma8d5hz8eiNPjyryqskzf8g5UoUs6YdySM5ocg+WPdEwgbjMH8owc2EwmKl
	 9xV4DIjWejWBicBnASMNTxuu3QoejFCtuhu4Z1L5LUZrbchGCdgyfQPBph6W6zWqwDtFU
	 VY7Cote2IcePHZX4P/j2Z0Q9BkwY4y+g+ue5Txy2t5kcI/hImh2rZqbhDuBXJGEQ9vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163727;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qCbPsV06ClullcVI1Yggq0JDOG9vj/7iW0L752539Wk=;
	b=SXbc2wlpW59dydpJOqYnzyj6+wcsjSiB7pmbhPq82jqfZ73hlQVdm4cd83v31cSm6zLi
	 pTyt+zqiDLvOaMp1ejc4DKkK1dVEyDisVsFxyOtJ2hJhZ6KDZa9Ai21ah7tSGGBzEQLrH
	 jFnLO3Q+VgIAd/qh6tfiyWYUe3EoMw+r/3UiAw0mzMRkrZdmNzZtC2B2tzljflaW16hav
	 cCVNGINz/dAiAtAzeXDQIqXOwNJG1Q8LAE4sZ/qxM0rFRHOM/rplv/l9zOzLb+kK0+3/V
	 yhYDNQudFXo+JNWHr7/eY1kVpIrs814mY6Gi38Ci4pfd5unZaDZBIZGSjKuda+jd62g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A2A606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 01:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8642a91b400so5025642a34.3
        for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 17:55:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163726; x=1798768526;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qCbPsV06ClullcVI1Yggq0JDOG9vj/7iW0L752539Wk=;
        b=shgfMTXX/YoEr8Ppk4N2681fSutPN2D7i2zUUL/g9DZhV4cuubZ8cGuTo8aobkyCGm
         5L7MCEjHXzpYwUm16ay3NzINdFRBM4ZIbIPBctR1rYt/RQUj7s11ROxgudw8i4MAKBhn
         xjVoXNT7T2oBRr9LL99kAlH5q+q4eyfi+GmI+F1bkkH7JCXF86yXOBDtITqjbTKJP62a
         QRqHwWv9yb2hmtsNcva8I837iz17kAvheD/vp/+95eO21mPMjjzTabtVYFFPtdgD4+6E
         khLHLXAGU/qRpaTcVCVFhSwWAE/YtCOmD0Ty9187b+fklUHzA4YGrmsRZRkTSWMwKWXq
         xwgw==
X-Gm-Message-State: AB4q+uFWDat9N0oD2Y7C/L67X/HWXxt2GPtzMN/LvjeurcSIPa2O4bDJ
	27FqDhJU+WFe6u5t4nD5T+dn23taENEIqSy32+fQwmr479HylwhnrRdd52C4NvMBVRAtD8MK6ce
	GVaMJrCK8jsoOqJqsJ2UqNmq8b+u6YUNUnzTXSkJ8vHAm98YmurYHyXQGt38=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:538d:b0:588:840a:e3dd with SMTP id
 5614622812f47-589a0595412mr8218291b6e.2.1798163726054; Thu, 24 Dec 2026
 17:55:26 -0800 (PST)
Date: Thu, 24 Dec 2026 17:55:26 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2dcd0e.0dd17b64.7f3a.0005.GAE@google.com>
Subject: [moderation/CI] Re: partial huge: early-reserved, lossless promotion
 to huge pmd
From: syzbot ci <syzbot+cie42ec918e78c7469@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v1] partial huge: early-reserved, lossless promotion to huge pmd
https://lore.kernel.org/all/20261217-partial-huge-v1-0-9a3fbb223444@tencent=
.com
* [PATCH RFC 1/5] mm: thp: add PARTIAL_THP base operation and configuration
* [PATCH RFC 2/5] mm: thp: partial: add partial large folio fault and huge =
pmd transfer
* [PATCH RFC 3/5] mm: thp: partial: support transfer to huge pmd
* [PATCH RFC 4/5] mm: thp: partial: support deferred split of partial huge
* [PATCH RFC 5/5] mm: thp: partial: fix some pte leaks of partial folio

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/222240d0-7f45-4059-98a9-ab1b90a5ed15

***

kernel build error

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/l=
inux.git
base:      0c2bc7e77f8a46125d6da37a048612fe7dd4be24
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/c5c014ad-eba4-4da3-b24a-ffa1f720f1e=
8/config

./include/linux/swapops.h:139:19: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_NUM'
./include/linux/swapops.h:144:19: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_NUM'
./include/linux/swapops.h:149:19: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_NUM'
./include/linux/swapops.h:173:19: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_FLAG'
./include/linux/swapops.h:181:19: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_NUM'
./include/linux/swapops.h:186:19: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_NUM'
./include/linux/swapops.h:191:19: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_NUM'
./include/linux/swapops.h:269:28: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_FLAG'
./include/linux/swapops.h:316:19: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_NUM'
./include/linux/leafops.h:169:17: error: use of undeclared identifier 'SWP_=
THP_PARTIAL_NUM'
./include/linux/leafops.h:174:7: error: use of undeclared identifier 'SWP_T=
HP_PARTIAL_NUM'
./include/linux/leafops.h:176:7: error: use of undeclared identifier 'SWP_T=
HP_PARTIAL_NUM'
./include/linux/leafops.h:178:7: error: use of undeclared identifier 'SWP_T=
HP_PARTIAL_NUM'
./include/linux/leafops.h:182:7: error: use of undeclared identifier 'SWP_T=
HP_PARTIAL_NUM'
./include/linux/leafops.h:184:7: error: use of undeclared identifier 'SWP_T=
HP_PARTIAL_NUM'
./include/linux/leafops.h:186:7: error: use of undeclared identifier 'SWP_T=
HP_PARTIAL_NUM'
./include/linux/leafops.h:193:7: error: use of undeclared identifier 'SWP_T=
HP_PARTIAL_NUM'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[akpm@linux-foundation.org baohua@kernel.org baolin.wang@linux.alibaba.com =
baoquan.he@linux.dev bp@alien8.de chrisl@kernel.org dave.hansen@linux.intel=
.com david@kernel.org dev.jain@arm.com harry@kernel.org hpa@zytor.com jannh=
@google.com kas@kernel.org kasong@tencent.com lance.yang@linux.dev liam@inf=
radead.org linux-kernel@vger.kernel.org linux-mm@kvack.org linux-trace-kern=
el@vger.kernel.org ljs@kernel.org mathieu.desnoyers@efficios.com mhiramat@k=
ernel.org mhocko@suse.com mingo@redhat.com nico.pache@linux.dev nphamcs@gma=
il.com olicezou@tencent.com pfalcato@suse.de riel@surriel.com rostedt@goodm=
is.org rppt@kernel.org ryan.roberts@arm.com shakeel.butt@linux.dev shikemen=
g@huaweicloud.com surenb@google.com tglx@kernel.org usama.arif@linux.dev vb=
abka@kernel.org x86@kernel.org youngjun.park@lge.com ziy@nvidia.com zoucaox=
@gmail.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

