Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349761;
	b=UHvncAuwpPGL3Sd6KBr5ykw4ZHg9ocdg19MS8xUBmI6GrC1mTCuPVl/gqOBXvn4NeMOH
	 fDX9lhyQGzLxihd2Kys+OJ5CwvE0omLmTAgddzDrnCf7pywyvPBLUGf/rW+K396fNt/u2
	 38GL0UUUoAzXw6mFPnTNTygXehLuedRq0pSAydF/u+Pt8dY3shtN4iypxQuncl1YIZTPR
	 VQx+s+sKXlUOyyhKSFNhLyYJj1Eoc8T0EeKXw6rP2vYRW60V6B74MUNcSyyFIb6hwhoUS
	 WgRwNBexldjdiG7Oz32PbSpSI1C3KG6tCOJCwYL9iZVs0YpVQm/Lqfe4J0zM1piobXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349761;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=RFppuEq/38z4tDXvIn0MqhTNrkrzSwyeImmJDHEk1AM=;
	b=L7kygruByUAVFaYwRREPjAF5f8gRfdjqsM9wnH9l7yaeOgc0csgk/0R8aCsN5ilE5ARm
	 Byzjwgl1rVsaq7V8HOEEVHV33QOyG+stcVB4g4wFG77GAn7wcGFBTx0aCETf1m5EIs8o7
	 7glmDGJgOGYpqudJCB1VAWwTMPbHm0MoB/Ox+erbwvF8Gtb6uFQKNsLMnMUnyaj5EKZKS
	 3c6GoC1KMAAgWFPdeZjK0N8JZpNjId0OLP58tKPArXw8RU2T9Hy7HVMKmvTEMsNFHTkZf
	 Hp/7pyhFLt2LF2b0HZxsjkIQceizwRlBWtD0ymo3OgFFzJesd6SHxuSWofiA5NBMCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cO51gYmC;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F2A606A32C;
	Fri,  4 Dec 2026 02:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F2A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cO51gYmC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=RFppuEq/38z4tDXvIn0MqhTNrkrzSwyeImmJDHEk1AM=;
	b=cO51gYmCRRnhv4bQIMJd+8F/M6jykrIkPJt0ZfTtpGth/8e3vqayNyJBtrHW6p
	CtcsYchgM/aIUsq4CPxAc3HjjeWQSnIOLjkmOnqqX7/W1Gh0KnzDdduwFCxpXoOt
	u5ixOadL6hQcKjOLllrGImqyXWt1n1flIAkZpCQ0rDDoA=
Received: from [IPV6:2409:8900:1a93:161a:c60e:f498:b167:bbb2] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXf4opHxJrCPOzMQ--.17266S2;
	Fri, 04 Dec 2026 10:02:20 +0800 (CST)
Message-ID: <07466062-2bc6-4cad-9acf-694b851998ef@163.com>
Date: Fri, 4 Dec 2026 10:02:17 +0800
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
To: syzbot ci <syzbot+ci21b2d842c5457359@syzkaller.appspotmail.com>,
 ernest.borowski.git@proton.me, hyc.lee@gmail.com, linkinjeon@kernel.org,
 linux-kernel@vger.kernel.org, ntfs@lists.linux.dev, stable@vger.kernel.org,
 zhanxusheng1024@gmail.com, zhanxusheng@xiaomi.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
References: <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXf4opHxJrCPOzMQ--.17266S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXrWkXFyfAr4kCr1kCFyxAFb_yoW7Jr4rpr
	y3KF4DGr4IqFn8AFW7Gr1UAr48ur4Yya1UWrWxGr1fZ3WUXrnrJrykGFWUArWDJ34UZa4a
	yF1q9w18tF15ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UoVb9UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Q4y-GsSHy6yugAA3p



在 2026/12/3 21:39, syzbot ci 写道:
> syzbot ci has tested the following series
> 
> [v12] ntfs: trim the sizes after a short write
> https://lore.kernel.org/all/20261127031053.3695758-1-zhanxusheng1024@gmail.com
> * [PATCH v12] ntfs: trim the sizes after a short write
> 
> and found the following issue:
> WARNING in iomap_iter
> 
> Full report is available here:
> https://ci.syzbot.org/series/e9a896ef-5d0c-4800-ab40-719f4503c10a
> 
> ***
> 
> WARNING in iomap_iter
> 
> tree:      torvalds
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux
> base:      0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/a1ab6509-642b-4ccb-aaa7-76aab177bec7/config
> syz repro: https://ci.syzbot.org/findings/87f90618-fd87-4cea-9211-3e100f96a1bd/syz_repro
> 
> ------------[ cut here ]------------
> iter->iomap.offset + iter->iomap.length <= iter->pos
> WARNING: fs/iomap/iter.c:39 at iomap_iter_done fs/iomap/iter.c:39 [inline], CPU#1: syz.0.20/6344
> WARNING: fs/iomap/iter.c:39 at iomap_iter+0x541/0xa80 fs/iomap/iter.c:125, CPU#1: syz.0.20/6344
> Modules linked in:
> CPU: 1 UID: 0 PID: 6344 Comm: syz.0.20 Not tainted syzkaller #0 PREEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
> RIP: 0010:iomap_iter_done fs/iomap/iter.c:39 [inline]
> RIP: 0010:iomap_iter+0x541/0xa80 fs/iomap/iter.c:125
> Code: 0f 0b 90 e9 3b fb ff ff e8 2c 2c 4f ff 90 0f 0b 90 e9 30 fc ff ff e8 1e 2c 4f ff 90 0f 0b 90 e9 61 fc ff ff e8 10 2c 4f ff 90 <0f> 0b 90 e9 c9 fc ff ff e8 02 2c 4f ff 90 0f 0b 90 e9 fb fc ff ff
> RSP: 0018:ffffc9000380eeb8 EFLAGS: 00010293
> RAX: ffffffff827a33a0 RBX: ffffc9000380efa8 RCX: ffff888171c50000
> RDX: 0000000000000000 RSI: 0000000000150000 RDI: 000000000013e000
> RBP: 000000000013e000 R08: ffff88811d6f788f R09: 1ffff11023adef11
> R10: dffffc0000000000 R11: ffffed1023adef12 R12: 1ffff92000701dfb
> R13: 1ffff92000701df5 R14: ffffc9000380efa0 R15: 0000000000150000
> FS:  00007fd630c3f6c0(0000) GS:ffff8882a77ed000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007fbdec814440 CR3: 000000011f964000 CR4: 00000000000006f0
> Call Trace:
>   <TASK>
>   iomap_readahead+0x3e9/0xf20 fs/iomap/buffered-io.c:751
>   ntfs_readahead+0x202/0x270 fs/ntfs/aops.c:251
>   read_pages+0x193/0x5a0 mm/readahead.c:174
>   page_cache_ra_unbounded+0x754/0x9d0 mm/readahead.c:315
>   do_page_cache_ra mm/readahead.c:348 [inline]
>   page_cache_ra_order+0xb47/0xee0 mm/readahead.c:558
>   do_sync_mmap_readahead+0x74b/0x960 mm/filemap.c:3466
>   filemap_fault+0x73d/0x12c0 mm/filemap.c:3620
>   __do_fault+0x138/0x2a0 mm/memory.c:5693
>   do_cow_fault mm/memory.c:6174 [inline]
>   do_fault mm/memory.c:6280 [inline]
>   do_pte_missing+0xfc9/0x3570 mm/memory.c:4800
>   handle_pte_fault mm/memory.c:6697 [inline]
>   __handle_mm_fault mm/memory.c:6849 [inline]
>   handle_mm_fault+0x1807/0x2f80 mm/memory.c:7016
>   faultin_page mm/gup.c:1140 [inline]
>   __get_user_pages+0x102b/0x1e90 mm/gup.c:1442
>   populate_vma_page_range+0x311/0x3f0 mm/gup.c:1878
>   __mm_populate+0x25f/0x390 mm/gup.c:1981
>   mm_populate include/linux/mm.h:4513 [inline]
>   vm_mmap_pgoff+0x36e/0x520 mm/util.c:586
>   ksys_mmap_pgoff+0x4dc/0x760 mm/mmap.c:619
>   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>   do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7fd62fda9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007fd630c3f028 EFLAGS: 00000246 ORIG_RAX: 0000000000000009
> RAX: ffffffffffffffda RBX: 00007fd630035fa0 RCX: 00007fd62fda9b59
> RDX: 000000000000000b RSI: 0000000000b36000 RDI: 0000200000000000
> RBP: 00007fd62fe3a18b R08: 0000000000000005 R09: 0000000000000000
> R10: 0000000000022852 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007fd630036038 R14: 00007fd630035fa0 R15: 00007ffd16543888
>   </TASK>
> 
> 
> ***
> 
> If these findings have caused you to resend the series or submit a
> separate fix, please add the following tag to your commit message:
>    Tested-by: syzbot@syzkaller.appspotmail.com
> 
> ---
> This report is generated by a bot. It may contain errors.
> syzbot ci engineers can be reached at syzkaller@googlegroups.com.

Hi,
    This should be fixed by 660cb7022966 ("ntfs: map a read past the end 
of the runlist as a hole"), which is in ntfs-next now.

Thanks,
Baolin.

