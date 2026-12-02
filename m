Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201427;
	b=URiF5HNufjrYC2d2Jk/p5k3QI6HK7tFTdepvBFXYd4k9MZk0nymmjClbNU4XNmQ5khvu
	 bmVKd2qrDu/zOuCmngCY6Pwu78L63KxOHFP5VAJjTnaIOFbynAVc5CUDWDRK94r/kIBMF
	 Osz1fKaqBS1+bu00thwAd9cKTlcfVEYSDjd+Q6bOEJ8sQMyPF4wmVLFezl4cAe3pBenEW
	 8Tdj1s8RDLSKONi+sx9rJvlUhu/vR2XS7AQdGBofm/rfpePVhFqjpjQqcySsYqdYIEqUW
	 PdOuC80UpdVgvQJgry/y0hLLVtEAu2zfiDYghdNzNnJ7V4Hbci2ZIVKXlzIFrBNOiqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201427;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sjORpUizdkQaFc3kzQBVVKhHWcCP1aCS7f7eWXiUD1A=;
	b=Fg6momPPzbbOW49PaEISyeVBR1sWjm5Jk9w9v7p82G5WWasEGw8C680XyDstiN2A74o7
	 D0GaXg8K+OW3rZasTBEJ14Zh8I770iiaBoEHffqATPYfg5sYcb1RxfTBaYdzx28k7dEaZ
	 uIZki35r/nCsDEDZ9bZGC9gcL5+1b6uEYr8KhBzL46BxQFWAFBbyXNRzHagGwyrnXF08c
	 8UO/I+5KxSQSQGc9qNGQy7FXADWce5gABO6yTN0RWWSbbyE9sBjYC5mFEns1Tovo8lUwy
	 NZiszqPS7hXTetH3EdfodIzb0hz3kdiBZsKJav1ZxBjcWi31pjwng+IVP9SM+E82kPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4472606A699
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 08:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4472606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71b16de75bbso7672873eaf.2
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 00:50:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201425; x=1796806225;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sjORpUizdkQaFc3kzQBVVKhHWcCP1aCS7f7eWXiUD1A=;
        b=v8ptMtD0nmdbVpD/xBCHQE+/gUqw7i94MiVHnbvvvimEv9pQGSdbLDK5sPQYmauS4U
         MSsA6zJm6BzD+oLp00Ub2bx3BYEOjHCnn5S8+CD0tmMBHeDicw5XhlNOjOVZtubFYju2
         Eqi4ivzGceLyZ5zKRc+GGXole7sdhI43m1GjnwOBoqUgnQ+KcbiW08ZQVVJpqYNxepRV
         Ru95AR1pL6t5+yVA1dlE8cESui1QTPeoZ2HV9W9AdgvXhqDms0mNAOJhbzvcl+VuLIPh
         gCI41xZ2/4BPJlKhh4unEJORxf3NPHeTlRhmLVS12+FtbiBkc46vJw2cqFJmDRp2rXY8
         7etQ==
X-Gm-Message-State: APuU4Z/kCBLJLF9ckzCf8qOQPXV+FOxFoQwTXDoGQZHKqleaVAj5bLtB
	6Um6ByHpcyzF+K8pcRuXGNgEQwZho/Wkl6Au+xtcORRyUF2oOgNAq8PcxCU5kFlktcI6zJ2vhCY
	TcW61sI2jc3EBf9/3A5fsFv1jtmonb1f8hXDnbM+1h+aqX7kRVrzkbMvg/Dw=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:612:b0:71a:d99b:e86e with SMTP id
 006d021491bc7-71b39486890mr34837510eaf.36.1796201425544; Wed, 02 Dec 2026
 00:50:25 -0800 (PST)
Date: Wed, 02 Dec 2026 00:50:25 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0fdbd1.3ba11d86.1c9c77.002e.GAE@google.com>
Subject: [moderation/CI] Re: mm/rmap: batch the unmap of large folios during migration
From: syzbot ci <syzbot+cib8234ca1d83f2c88@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v3] mm/rmap: batch the unmap of large folios during migration
https://lore.kernel.org/all/20261126-migrate-rmap-batch-v3-0-4112998fb472@a=
md.com
* [PATCH v3 1/3] mm/rmap: factor out migration PTE construction
* [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of try_to_=
migrate_one()
* [PATCH v3 3/3] mm/rmap: batch the unmap of large folios in try_to_migrate=
_one()

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/a6cc4051-0bdc-4a5d-90ca-53f916c31d28

***

kernel build error

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm=
.git
base:      872ceec1e3caf227655a58f7407a9c8493dcf56f
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/751ad256-6ce8-4fb2-8f46-9af9a9e78d7=
7/config

mm/rmap.c:2668:8: error: call to undeclared function 'page_anon_exclusive_b=
atch'; ISO C99 and later do not support implicit function declarations [-Wi=
mplicit-function-declaration]
mm/rmap.c:2864:8: error: call to undeclared function 'folio_try_share_anon_=
rmap_ptes'; ISO C99 and later do not support implicit function declarations=
 [-Wimplicit-function-declaration]
mm/rmap.c:2878:4: error: call to undeclared function 'set_softleaf_ptes'; I=
SO C99 and later do not support implicit function declarations [-Wimplicit-=
function-declaration]
mm/rmap.c:2888:3: error: call to undeclared function 'finish_folio_unmap_ba=
tch'; ISO C99 and later do not support implicit function declarations [-Wim=
plicit-function-declaration]

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[akpm@linux-foundation.org apopple@nvidia.com bharata@amd.com byungchul@sk.=
com david@kernel.org dev.jain@arm.com fvdl@google.com gourry@gourry.net har=
ry@kernel.org jannh@google.com joannelkoong@gmail.com joshua.hahnjy@gmail.c=
om kinseyho@google.com kmanaouil.dev@gmail.com lance.yang@linux.dev liam@in=
fradead.org linmiaohe@huawei.com linux-kernel@vger.kernel.org linux-mm@kvac=
k.org ljs@kernel.org matthew.brost@intel.com mhocko@suse.com rakie.kim@sk.c=
om riel@surriel.com rientjes@google.com rppt@kernel.org shivankg@amd.com su=
renb@google.com usama.arif@linux.dev vbabka@kernel.org weixugc@google.com y=
ing.huang@linux.alibaba.com ziy@nvidia.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

