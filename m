Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943630;
	b=OaXGZghtk0xLOW1lbLF7DCtGfV7oe6Qlb2/QSzEF6sYAdCdTXkc+cM/h3ItYaODnaoOn
	 JYFy8kK0DdHTUY6JN5nGHaBgT6gz6e+keXQIPsP4hxKgeekpvRgbDHXhSndqicJGHuwtV
	 fhdzr3CFT776sGqQNNw8sbdLdeLRS6b6ajpprj3ulD87D8jcvAnE7H9BU3XQmPbmW1GtX
	 qmKLziyUREz59+gbYoiayLDaFx0FkSEJuVyMIKbz9zIbCkVM0f9Hi6RRhewZ42C5I0RW0
	 i9m0teOTkzKCu9+ZTxiwB/SrJ2AvXMTP31Doc5hWdy9vF5xQx3Af1kr3oYqZ8jAV4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
	b=q/VWo0C5H4k39z/mcY/nI7jZSmuULrs1IUpJ+hVnd3kJ4h2iAOqw5RfZjqIk3ar/DOad
	 zAGPlvpYIC6p9Ig39Ars/ZIe774WcQnUOsVECxa+ZtEJ8kavx6xQCNps/1DzDA4RHup8v
	 d8Gpw5xUGhdRHi2ltMtbU4OG1WK698G/ppevFTQT/NOxm9fzODTXL45MmMxx6Jzsnc6rz
	 SrwD9CGxJxRcUdk1Xm5t92yuhkMMVuD7iUPXvQQZ46ZxBWjd4kVYksGf9mc3OQsqZWqDW
	 vduryf/drBUXbiFN/BtpeX4whnMiutOpGDta/C1yFEyekNf/lqZGipDJhJYjzwq9tqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3Fh+dg1;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0781A606A336
	for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 12:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0781A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3Fh+dg1
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c599178442fso115543866b.2
        for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 04:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943628; x=1798548428; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
        b=q3Fh+dg1urEhe6g4pE+7WwFFthXid7btGx+zYUP93vsoLw+acgB9iVnzyKZM70YKms
         +V2qxZJy+6GGMUBEXGiNkpMdpI8NJyHiOWhN2YiwTLQ7MVfv0FTPO2tK+5/lTWVzLr/U
         +gzJA2Mf1+rV7eEWluGvfd4pS88voTgLMdT26NHYH3BCVq7c5FzBgaupLir7wS8vkGXW
         JaopuXX4zfuu4M67H5g86aopr5tJk9C+k17HEwCKpYRhBZbNVNqoiZ5p5z0xR1fAotP4
         6Pj9+/HuLY/rer5b62m9NBC3OxEMNtiZ28ilftXYLGpV8I1YRHB40HNts3vACOsPtIfe
         5UDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943628; x=1798548428;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
        b=pB2K0hZqmc8nn8ZUCQNr4sLWFvhY9bK2GGUBjCk6xsr8DbMB2NJi1d+EX14BfleGDT
         zKPBD80FHtRR7rL7sC/k4J/oFo9H5TCQZcAhN5U48l1KQCLlKAa2H85guKHQcXxYC0Jl
         +nYYf/EAy6mPFiAlPIrHoFSOctwnSLUkN3gaQgCZV1x6AfPq6spajCpYnrDu3psk8WcZ
         UFCQ4PadeF0iKc4Al2ej3BVPsiOk3Hy7ZFVJ59hTkqBFkoGbogxwg0ZCs7085EDHszFk
         K8WL3XAE6VdpZM+An/yft6Fc93rCXX22ZSiozKab1cr0YmgrrJJfuhz14L5Y9QW10VVv
         6Osg==
X-Forwarded-Encrypted: i=1; AL+hErHwXi+YHm+v0Ko1ni2KOg/bDNh3kl8tTYSh9+29KZj2U4ZotdC6y6H8r+BfzXNLh7Wnt8b6NvQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsMCadNKKD3s6d228SMUfBxHaEu1xIK17opcTaPY0QGy0mAS+D
	tBLjwNpg1dN8Ctm/UtkvL9ohqtNl9osaM2OGwoSoNPVpV4EekK3L8SoU
X-Gm-Gg: AZFdTZfOlvsBNA404/MhFsYoOjWqjqtSuUC8M1bKKvLAWYKUOV+1483xsJEU+NjdhEJ
	pA0VIqWmRKT/NOZmp1izAt1dEodOt7eNUh8UoY99UvXPDp7asF/hgSdhp1x+dmU5N44+CUDaEri
	uQOua2u17dzmEw6gTJEm4PJyNpT1ij4tA7/lsOMxOZfn8A0jDlbSpzwZwyK+RFpTGjU7AmsyOPK
	Qh2p6j4drsgA8M7lSQChlifvcMn6BAnLWckx9t4YJ6jCg5whk5Wm5BqmYuH/8yItNYEVZMTVt/S
	E80itbrT6PzNTNbcjfo9HHXQkAXw+UBmmXizcr8rqjzTM9dQpDwJazmR0kAE/WY3cWMt1gYfPBu
	zr+W7+5plUkfTuUcn1q7E8JB1ZOZ6Ubczh0jniV5E8MApH/a74IrMU9C8rviQpSBx6x6eNi+12r
	rBabqHmCI3+kvNCgzSar4OPLnCaZ0Aq6QXgQc8UFEuj97EJsajFdd57nyyeuKU2TalE1kjfYHJ9
	4FthZ97LFOfG+8537RlTKT0dmJg/x1WDOKM4R88tXeCT67tHcBMNbDkceyNdzXUtf85sXHqUvjb
	AF2ZVgdXP8sEJcZt/qihNhjf4wVdBSi354Xp9ERndVVmmdlqSTXtt2b3YrwvurA/qiD1bkY0rzh
	ZC8iJ/YBXTtvjmjJwwV8HGvsC8ahgpEecGZ9prCAMyErZ7zNcmhMTkSz1DbgGwYZ/XcXwS7QJqX
	tNk57ENW+XvXTGarN+W5DL0jXKI7GAf1z2xwIj0a1HXNWVgtIQUaeZAElxIyu67ZGXL2UBMfT8f
	Un1nQolG7uDyA==
X-Received: by 2002:a17:906:5188:10b0:c59:eebb:e70c with SMTP id a640c23a62f3a-c59eebbe8d0mr67125266b.49.1797943628154;
        Tue, 22 Dec 2026 04:47:08 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm242013466b.84.2026.12.22.04.47.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:47:07 -0800 (PST)
Message-ID: <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>
Date: Tue, 22 Dec 2026 13:47:07 +0100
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
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
 Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com, syzbot@lists.linux.dev
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
 <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 17:26, Alan Stern wrote:
> Why doesn't the new code also require the sb_writers lock, given that 
> it's doing basically the same thing as the old code?
The extra sb_writers lock comes from looking up the last component of
the path, not from opening the file itself. When filp_open() opens a
file with O_RDWR and the last component is not cached, the slow lookup
calls mnt_want_write(). This is the recursive lock in the report.

kern_path() resolves the path without taking that write lock. Then
file_open_root(&path, "", ...) opens the path returned by kern_path().
The empty name means there is no last component to look up, so the
mnt_want_write() call is skipped.

The same empty-name file_open_root() pattern is already used by the
open_by_handle_at() code in fs/fhandle.c and by namespacefs in
fs/nsfs.c.

The permission checks and the actual file open still happen. Only the
lookup step that caused the recursive sb_writers lock is avoided.

Thanks,
-- 
Krystian Kaniewski
