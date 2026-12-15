Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310685;
	b=Fdn/AKQynRWQkAS5wLtNWrPNP0RuMG/gPnbEGZIk2uPio16zmSiPtlG62WKi9Qv9xGKa
	 vfxnFAqTLwdYVVhVg5CZwfROqqEbesjUG2UnGNIq8ZMFcGqwwGvt+ud9LXUq6+MVwksaD
	 zqnIy1/MGcnaBMnNhIZnB/Kj6s6GC/qkSbiGOA1x4+jQXgpsnw6R3PoGt9UH/w7x/e+3u
	 Oy7OqjkWXrAstmH88JtLiIHcTuEhjsDaBgn+fVWqopO2jMN4jiwAA+pD8zdT+PZcmNfSP
	 e6yZb4501ffXlDuQEShkVxTRfbRV2DAS6IqJVeLSTcHyTZ5bR2E2wZU67r/ORB5h2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310685;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kDB2IbqXcyRPb93Kc5q58+r/nGQp+jb4rJCJBDASQv8=;
	b=kXBa6omljxgucdjhGFkoXGyJZQoQvmK4XUH9pArlJrcU+pwsFt8moDYkSlwreV6PwJ42
	 ztIq21O9ldqH8f42nJ7YjLlXi91WmxcgzZ8RmFiA8y8mB7i/kkCGZsgy2SMp9/lBZtpoF
	 e0ONtIjKbJtCdTtYw1z4qR6D2wTQiM5+p+e7ct/e8CU3sm32lnJoh6ERiyGgIuoL2qJh7
	 FGauPtkrfhmcTHc5Wjw6BHqFXlD1tWcmVXz4ZTjJJXtomYZ5FXxxpm/av/iUA5Nfk1DNR
	 +EeiUNwbF3+/EUwFfvGy0M3RdDdSMzyDfX//HwsKVKmwiSoEG5A/F+e5LkGR04y3WFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A8B606A31D
	for <syzbot@lists.linux.dev>; Tue, 15 Dec 2026 04:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71be386bb06so685688eaf.1
        for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 20:58:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310684; x=1797915484;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kDB2IbqXcyRPb93Kc5q58+r/nGQp+jb4rJCJBDASQv8=;
        b=WULYRcOR9Iv5waAiLcumGy2jUoSmEXNRib+eq7nrPl4CuHcg1ca/wYGXjUGGosR0XU
         VHSnO8Dr7lr88ZzQfQZZoVlBFlNYvxo54h+gPMovyBey6qpZn7ISD4npy3BgDrlW4j6a
         z0VB1MFXpgpXLdfFOeU315nZ2BAGGRl0J00IJYhhi1wpEnnz8kfQgFq4Uwe744/WeGDO
         heeBY/i/Xf4OS7YVlIRnZRmxnFdawsKYslHG54QdZlNGvVL9F6HbwY+MefgzFSqfUvz4
         b6MN8EVjHHCmdhaqI+ewYm19a8yoLFFo23g7UoLvKXzuhcDRAoK/7j7eOJ8VtHsCajaI
         eT+g==
X-Gm-Message-State: APuU4Z+73mgnEqgaScqNQSC3ly7He0bIE6pEslNdbK1BnK6VkrzVdlax
	gEpDzFedB1rauKCyOb/5a9DKcXXRWyV4Q9KfkGySNEG0T4MG4FBsXLapOKFlMdficKWdICbNK1X
	barPUk/iwLMloDmtO0ZcdHuKUpnp0jQBWKDRsKpepVb8nkO1DnJ3Y4SuEREY=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:83c5:10b0:716:e25c:4a83 with SMTP id
 006d021491bc7-71df9eba727mr575730eaf.11.1797310683678; Mon, 14 Dec 2026
 20:58:03 -0800 (PST)
Date: Mon, 14 Dec 2026 20:58:03 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b20c8db.c93f39fe.28201d.0071.GAE@google.com>
Subject: [moderation/CI] Re: kdump: reduce vmcore size and capture time
From: syzbot ci <syzbot+ci78deb944e3dd4286@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v11] kdump: reduce vmcore size and capture time
https://lore.kernel.org/all/20261208024932.2843062-1-chenwandun1@gmail.com
* [PATCH v11 1/8] riscv: build crash_mem ranges from memblock instead of re=
source tree
* [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks into the =
weak default
* [PATCH v11 3/8] crash_core: serialize crash header preparation against ho=
tplug
* [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_me=
m_region()
* [PATCH v11 5/8] memblock: introduce MEMBLOCK_NODUMP flag
* [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
* [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries with MEMB=
LOCK_NODUMP
* [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when building vm=
core ELF header

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/41104636-41f6-4d90-b924-39c178445808

***

kernel build error

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm=
.git
base:      c27a2b8918178edbb28c3ae5ed0317f10ce80295
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/e5e87880-ea18-4afd-8028-1bc638d95e7=
6/config

drivers/of/of_reserved_mem.c:691:6: error: use of undeclared identifier 're=
served_mem_reserve_failed'; did you mean '__reserved_mem_reserve_reg'?

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[akpm@linux-foundation.org alex@ghiti.fr aou@eecs.berkeley.edu baoquan.he@l=
inux.dev bp@alien8.de catalin.marinas@arm.com chenhuacai@kernel.org chenwan=
dun1@gmail.com dave.hansen@linux.intel.com devicetree@vger.kernel.org hpa@z=
ytor.com iommu@lists.linux.dev kernel@xen0n.name kexec@lists.infradead.org =
linux-arm-kernel@lists.infradead.org linux-kernel@vger.kernel.org linux-mm@=
kvack.org linux-riscv@lists.infradead.org loongarch@lists.linux.dev m.szypr=
owski@samsung.com mark.rutland@arm.com mingo@redhat.com palmer@dabbelt.com =
pasha.tatashin@soleen.com pjw@kernel.org pratyush@kernel.org robh@kernel.or=
g robin.murphy@arm.com rppt@kernel.org ruanjinjie@huawei.com ruirui.yang@li=
nux.dev saravanak@kernel.org tglx@kernel.org will@kernel.org x86@kernel.org=
]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

